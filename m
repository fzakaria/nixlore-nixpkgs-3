From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 11:02:02 +0000
Message-ID: <7272.c92769745@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92769745
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure... well, it's a bit complicated to explain but I'll try.
Basically, I have 3 levels of configuration:

First off, I have files such as:
```
config-homeserv.nix
config-wizylap.nix
config-atom.nix
...
```
... each of which is a valid `configuration.nix` file, one per machine that I administer.
These have references to custom, local software, and import other modules. In particular, my home server is running Hydra, so `config-homeserv.nix` imports the Hydra module, which is inside of a local git checkout (the git repository of Hydra).
The location of this git checkout (and of all other custom software packages) has a default value, so that I don't have to manually provide it when I'm deploying it.

On a second level, I have a file called `wizynet.nix` which is a valid `nixops` logical network configuration.
It looks like this:
```
 1 {
 2   network.description = "Wizy network";
 3 
 4   homeserv = {
 5     require = [ ./config-homeserv.nix ];
 6     deployment.targetEnv = "none";
 7     deployment.targetHost = "192.168.x.x";
 8   };
 (...)
16   atom = {
17     require = [ ./config-atom.nix ];
18     deployment.targetEnv = "none";
19     deployment.targetHost = "x.x.x.x";
20   };
...
```
It basically just imports the `config-*.nix` files.
These allow me to use `nixops deploy` on my laptop to deploy all my configurations to the remote machines.
Like I said, since all the paths to my custom software have default values, I don't have to provide it manually when using `nixops deploy`.

However, building everything on my laptop would be a nightmare.

So finally, I have a file called `release.nix` which my personal Hydra instance in my home server tries to build (as a jobset).
This `release.nix` is responsible for building all the configurations of all my machines. Among other things, it imports `wizynet.nix`.
This way, since my personal Hydra instance is configured to build the software of all my machines, when I use `nixops deploy` on my laptop, it will just fetch all the already-built packages from my home server and simply copy it to the remote machines.

However, the custom software packages which are stored on my home server are in different paths than what I have on my laptop.
So what I do is to just manually configure the paths on my Hydra jobset as arguments to the Nix expression.
This is what `release.nix` looks like:
```
 1 {
 2   wizynet
 3 , hydra_path
 4 , rg_path
 5 , wizytests_path
 6 , kodiOffPath
 7 , nixpkgs
 8 }:
 9 
10 let
11 
12   pkgs = import nixpkgs { };
13 
14   eval = modules: (import <nixpkgs/nixos/lib/eval-config.nix> {
15     inherit modules;
16     extraArgs = {
17       inherit hydra_path rg_path wizytests_path kodiOffPath;
18     };
19   });
20 
21   bareMachines = import ./wizynet.nix;
22 
23   machines = bareMachines // {
24     wizylap = {
25       require = [ ./config-wizylap.nix ];
26     };
27   };
28 
29   machine_names = builtins.filter (n: n != "network") (builtins.attrNames machines);
30 
31   priorities = {
32     wizylap = 130;
33     homeserv = 120;
34     atom = 110;
35     #xen = 110;
36     kodi = 110;
37   };
38 
39 in
40 
41 pkgs.lib.listToAttrs (map (machineName: {
42   name = machineName;
43 
44   value =
45     let
46       requires = (builtins.getAttr machineName machines).require;
47       eval_system = eval requires;
48     in
49       eval_system.config.system.build.toplevel // {
50         meta = {
51           schedulingPriority = builtins.getAttr machineName priorities;
52         };
53       };
54 }) machine_names)
```

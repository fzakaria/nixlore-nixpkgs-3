From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Fri, 10 Apr 2015 15:22:30 +0000
Message-ID: <7272.c91590629@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-91590629
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Thanks, your suggestion fixes the example I gave.

However, now I am getting an infinite recursion due to exactly the problem you mentioned, of default arguments deciding which imports are used.
This is in the `configuration.nix` of my home server:

```
{ config, pkgs, lib, hydra_path, ... }:

{
  _module.args.hydra_path = lib.mkDefault "/root/src/localrepos/hydra";

  require = [
    (...)
    "${hydra_path}/hydra-module.nix"
  ];

  (...)

  services.hydra = {
    enable = true;
    package = (import "${hydra_path}/release.nix" {}).build.x86_64-linux;
    dbi = "dbi:Pg:dbname=hydra;user=hydra;";
    hydraURL = "http://homeserv:3000";
  };

  (...)
}
```

In fact, if I simplify the configuration to the following very short `configuration.nix`, I am still getting the infinite recursion:

```
{ config, pkgs, lib, hydra_path, ... }: 

{
  _module.args.hydra_path = lib.mkDefault "/root/src/localrepos/hydra";

  require = [
    "${hydra_path}/hydra-module.nix"
  ]; 
}
```

This is the exact error for the short example:

```
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at "/nixdev/nixpkgs/nixos/lib/eval-config.nix":50:5:
while evaluating the attribute ‘config’ at "/nixdev/nixpkgs/lib/modules.nix":82:25:
while evaluating ‘yieldConfig’ at "/nixdev/nixpkgs/lib/modules.nix":69:29, called from "/nixdev/nixpkgs/lib/modules.nix":68:16:
while evaluating ‘mergeModules’ at "/nixdev/nixpkgs/lib/modules.nix":160:26, called from "/nixdev/nixpkgs/lib/modules.nix":59:17:
while evaluating ‘mergeModules'’ at "/nixdev/nixpkgs/lib/modules.nix":164:36, called from "/nixdev/nixpkgs/lib/modules.nix":161:5:
while evaluating ‘concatMap’ at "/nixdev/nixpkgs/lib/lists.nix":54:18, called from "/nixdev/nixpkgs/lib/modules.nix":200:9:
while evaluating ‘fold’ at "/nixdev/nixpkgs/lib/lists.nix":20:19, called from "/nixdev/nixpkgs/lib/modules.nix":59:38:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":27:8:
while evaluating ‘closeModules’ at "/nixdev/nixpkgs/lib/modules.nix":86:27, called from "/nixdev/nixpkgs/lib/modules.nix":54:16:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":88:49, called from "/nixdev/nixpkgs/lib/lists.nix":49:19:
infinite recursion encountered
```

I guess this qualifies as a use case?

Or is there a better way of including the Hydra module into one's `configuration.nix`, in such a way that this configuration can be built by a Hydra jobset but in a way that the jobset can override the path to the Hydra repository?

From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Mon, 16 Nov 2015 13:39:12 +0000
Message-ID: <7272.c157028786@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-157028786
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman 
Sorry again for the delay, these issues / pull request slipped out of my way.

I was re-reading what you described above, and I wondering why you need the hydra_path and other to be arguments of the modules, and not argument of a function which produces a module?

What I mean is that your configuration would become something like:

```
 1 {
 2   network.description = "Wizy network";
 3 
 4   homeserv = {
 5     require = [ (./config-homeserv.nix {}) ];
 6     deployment.targetEnv = "none";
 7     deployment.targetHost = "192.168.x.x";
 8   };
 …
```

where the `config-*.nix` file would be something like:

```
{ hydra_path ? ./hyfra/module.nix }:
{ pkgs, config, ... }:

{
  …
}
```

From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #7272 - Allow users to override importsArgs in eval-config.nix.
Date: Sun, 02 Aug 2015 15:10:12 +0000
Message-ID: <8932.c127035412@nixpkgs.nixlore.dev>
In-Reply-To: <8932@nixpkgs.nixlore.dev>
References: <8932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8932#issuecomment-127035412
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you tell me how this fixes #7272?

I've tried applying your commit and then evaluating the following configuration:

``` nix
{ config, pkgs, lib, hydra_path, ... }:

{
  _module.importsArgs.hydra_path = lib.mkDefault "/root/src/localrepos/hydra";

  imports = [
    "${hydra_path}/hydra-module.nix"
  ];
}
```

... but this fails with:

```
error: while evaluating the attribute ‘config.system.build.toplevel’ at /nixdev/nixpkgs/nixos/lib/eval-config.nix:54:5:
while evaluating the attribute ‘config’ at /nixdev/nixpkgs/lib/modules.nix:86:25:
while evaluating ‘yieldConfig’ at /nixdev/nixpkgs/lib/modules.nix:73:29, called from /nixdev/nixpkgs/lib/modules.nix:72:16:
while evaluating ‘mergeModules’ at /nixdev/nixpkgs/lib/modules.nix:164:26, called from /nixdev/nixpkgs/lib/modules.nix:63:17:
while evaluating ‘mergeModules'’ at /nixdev/nixpkgs/lib/modules.nix:168:36, called from /nixdev/nixpkgs/lib/modules.nix:165:5:
while evaluating ‘concatMap’ at /nixdev/nixpkgs/lib/lists.nix:54:18, called from /nixdev/nixpkgs/lib/modules.nix:204:9:
while evaluating ‘fold’ at /nixdev/nixpkgs/lib/lists.nix:20:19, called from /nixdev/nixpkgs/lib/modules.nix:63:38:
while evaluating ‘fold'’ at /nixdev/nixpkgs/lib/lists.nix:23:15, called from /nixdev/nixpkgs/lib/lists.nix:27:8:
while evaluating ‘closeModules’ at /nixdev/nixpkgs/lib/modules.nix:90:27, called from /nixdev/nixpkgs/lib/modules.nix:58:16:
while evaluating anonymous function at /nixdev/nixpkgs/lib/modules.nix:92:49, called from /nixdev/nixpkgs/lib/lists.nix:49:19:
infinite recursion encountered
```

When trying the old way:

``` nix
{ config, pkgs, lib
, hydra_path ? "/root/src/localrepos/hydra"
, ... }:

{
  imports = [
    "${hydra_path}/hydra-module.nix"
  ];
}
```

... it also fails with infinite recursion.

What am I doing wrong?

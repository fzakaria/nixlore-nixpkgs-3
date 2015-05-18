From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Mon, 18 May 2015 15:37:03 +0000
Message-ID: <7835.c103106631@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-103106631
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I'm not having much success with this fix.

I have done exactly like you said in your April 14th's comment in #7272, with the exception that I've added a `pkgs` argument because I need it in my configuration, e.g.:

```
{ config, pkgs, lib, hydra_path ? "/some/path/hydra", ... }:

{
  imports = [
    ...
    "${hydra_path}/hydra-module.nix"
  ];
  importsArgs = [ "hydra_path" ];
  …
}
```

Even though I've applied the 2 commits in this PR, I'm getting this error:

```
building all machine configurations...
error: The option `importsArgs' defined in `/backup/root/src/wizynet/config-homeserv.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)
error: unable to build all machine configurations
```

With `--show-trace`:

```
building all machine configurations...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixops-machines’ at "/nixdev/nixpkgs/pkgs/build-support/trivial-builders.nix":10:14:
while evaluating anonymous function at "/nix/store/dz0v241nyc5bv2x3l5ij54nxfv7m7gab-nixops-1.3pre1455_6ac0752/share/nix/nixops/eval-machine-info.nix":143:46, called from "/nixdev/nixpkgs/lib/attrsets.nix":135:52:
while evaluating the attribute ‘config.system.build.toplevel’ at "/nixdev/nixpkgs/nixos/lib/eval-config.nix":50:5:
while evaluating the attribute ‘config’ at "/nixdev/nixpkgs/lib/modules.nix":82:25:
while evaluating ‘yieldConfig’ at "/nixdev/nixpkgs/lib/modules.nix":69:29, called from "/nixdev/nixpkgs/lib/modules.nix":68:16:
while evaluating ‘fold’ at "/nixdev/nixpkgs/lib/lists.nix":20:19, called from "/nixdev/nixpkgs/lib/modules.nix":75:11:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":27:8:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":75:20, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold’ at "/nixdev/nixpkgs/lib/lists.nix":20:19, called from "/nixdev/nixpkgs/lib/modules.nix":76:13:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":27:8:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":76:25, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":26:34:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":26:34:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":75:20, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold’ at "/nixdev/nixpkgs/lib/lists.nix":20:19, called from "/nixdev/nixpkgs/lib/modules.nix":76:13:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":27:8:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":76:25, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":26:34:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":76:25, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":26:34:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":26:34:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":75:20, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold’ at "/nixdev/nixpkgs/lib/lists.nix":20:19, called from "/nixdev/nixpkgs/lib/modules.nix":76:13:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":27:8:

(...)

while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":75:20, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold’ at "/nixdev/nixpkgs/lib/lists.nix":20:19, called from "/nixdev/nixpkgs/lib/modules.nix":76:13:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":27:8:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":76:25, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":26:34:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":76:25, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":26:34:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":76:25, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
while evaluating ‘fold'’ at "/nixdev/nixpkgs/lib/lists.nix":23:15, called from "/nixdev/nixpkgs/lib/lists.nix":26:34:
while evaluating anonymous function at "/nixdev/nixpkgs/lib/modules.nix":76:25, called from "/nixdev/nixpkgs/lib/lists.nix":26:14:
The option `importsArgs' defined in `/backup/root/src/wizynet/config-homeserv.nix' does not exist.
error: unable to build all machine configurations
```

Am I doing something wrong?

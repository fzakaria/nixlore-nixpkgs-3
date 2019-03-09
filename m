From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sat, 09 Mar 2019 21:22:14 +0000
Message-ID: <57123.c471223051@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-471223051
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Module `configuration.nix:anon-1' has an unsupported attribute `_file'

that is because it is a top-level module parameter. You can't place it into random config, you have to massage module first.

> You don't have a filename in your example because you `evalModules` on a nix expression, try to supply a path instead

You're right. But in my case I did exactly `import`. Another example:
```
# simple-module-generator.nix
{
    module1 = {
        error = true;
    };
    module2 = {
    };
}
```
```
# simple-2-modules.nix
with import ./simple-module-generator.nix;
{
  imports = [ module1 module2 ];
}
```
```
nix-repl> evalModules { modules = [ ../simple-2-modules.nix ]; }
{ config = «error: The option `error' defined in `/home/danbst/dev/simple-2-modules.nix' does not exist.»; options = { ... }; }
```
Error is not in `simple-2-modules.nix` file.

From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sat, 09 Mar 2019 16:49:47 +0000
Message-ID: <57123.c471199664@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-471199664
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### haskellPackageOverrides
As for `haskellPackageOverrides`, it is better to comment it. Maybe it is deprecated by overlays? It will also remove the need for @peti to review this PR.

### functionTo
Do we need generic "function to"? I'm biased here, as I like my "dependently typed selector" variant (https://github.com/NixOS/nixpkgs/pull/44601#issuecomment-470908855). `listSelector`, `attrsSelector` and `overlay` are the only required function types. ... I'm not sure overlays are worth to encode in types.

### _file -> file
I've used `_file` for my custom modules already. There has to be backwards compat. But I also wonder why was it named like that. Maybe, to discourage usage? In that case I have a valid usecase:
```
let
  module1 = {
     key = "module1"; _file = "this_file.nix";
     config = { error.option = true; };
  };
  module2 = {
     key = "module2"; _file = "this_file.nix";
  };
in {
  imports = [ module1 module2 ];
}
```
```
# without _file
nix-repl> evalModules { modules = [ (import ../simple-2-modules.nix) ]; }
{ config = «error: The option `error' defined in `<unknown-file>' does not exist.»; options = { ... }; }

# with _file
nix-repl> evalModules { modules = [ (import ../simple-2-modules.nix) ]; }
{ config = «error: The option `error' defined in `this_file.nix' does not exist.»; options = { ... }; }
```
At least I know file name.

### make unifyModuleSyntax idempotent
> The previous patch made it accept its own output, this also makes it
idempotent.

I don't understand the comment. Which previous patch? As for changes, looks like you've removed `mkMerge` in cases when there is no `meta`, which is nice :+1:

### pushDownProperties

:+1: I've also discovered that inside module system sometimes code is duplicated to not introduce extra variables, which take memory. Can you verify that it isn't the case here?

### opaque type
This looks like introspection thing. It would generate questions - "what is this?". I guess a "module system manual" is needed now. I'm also not a фанат of introducing concepts without usages - maybe combine into one commit with next one?

### move defaults
I'm okayish here, just a note that it makes you an author in `git blame`. @7c6f434c do we care about `git blame` when moving large pieces of code?

### the last commit
looks very strange, have yet to review it.

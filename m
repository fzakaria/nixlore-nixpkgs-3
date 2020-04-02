From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support removing python from zfs/grub closure
Date: Thu, 02 Apr 2020 22:01:33 +0000
Message-ID: <84129.rc402621368@nixpkgs.nixlore.dev>
In-Reply-To: <84129.rc402595827@nixpkgs.nixlore.dev>
References: <84129@nixpkgs.nixlore.dev> <84129.rc402595827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84129#discussion_r402621368
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16918,7 +16918,7 @@ in
>  
>      zenpower = callPackage ../os-specific/linux/zenpower { };
>  
> -    inherit (callPackage ../os-specific/linux/zfs {
> +    inherit (callPackages ../os-specific/linux/zfs {

`callPackage <file>` is for when the file looks like
```nix
{ stdenv }: stdenv.mkDerivation { ... }
```
It makes the result of the call contain a `.override` attribute you can use to change the arguments.

`callPackages <file>` is for when the file looks like
```nix
{ stdenv }: {
  foo = stdenv.mkDerivation { ... };
  bar = stdenv.mkDerivation { ... };
}
```
It makes all the _attributes_ of the result contain a `.override` attribute you can use to change the arguments for any package individually.

If `callPackage` is used on the latter, you'd get
```nix
{
  foo = ...;
  bar = ...;
  override = ...;
}
```
as a result, without any `.override` on the actual derivations, which is why you couldn't `.override` on `pkgs.zfs` before this change.

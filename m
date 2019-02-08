From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix1: fix `perl-bindings` build
Date: Fri, 08 Feb 2019 16:50:38 +0000
Message-ID: <55146.rc255151714@nixpkgs.nixlore.dev>
In-Reply-To: <55146.patch.8092ca8312c5@nixpkgs.nixlore.dev>
References: <55146@nixpkgs.nixlore.dev> <55146.patch.8092ca8312c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55146#discussion_r255151714
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -110,9 +110,7 @@ let
>          outputsToInstall = [ "out" "man" ];
>        };
>  
> -      passthru = {
> -        inherit fromGit;
> -
> +      passthru = { inherit fromGit; } // (if includesPerl then { perl-bindings = nix; } else {
>          perl-bindings = stdenv.mkDerivation {

Could push the conditional in and maybe make this a bit nicer?

```nix
{
  # ...
  passthru = {
    inherit fromGit;
    perl-bindings = if includesPerl then nix else stdenv.mkDerivation {
      # ...
    };
  };
  # ...
}
```

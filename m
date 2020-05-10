From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: use idiomatic overlay names in the python manual example
Date: Sun, 10 May 2020 06:36:34 +0000
Message-ID: <87440.rc422596113@nixpkgs.nixlore.dev>
In-Reply-To: <87440.patch.c3e2f987796e@nixpkgs.nixlore.dev>
References: <87440@nixpkgs.nixlore.dev> <87440.patch.c3e2f987796e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87440#discussion_r422596113
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1049,12 +1049,12 @@ If you want the whole of Nixpkgs to use your modifications, then you can use
> [...]
> -  newpkgs = import pkgs.path { overlays = [ (pkgsself: pkgssuper: {
> -    python27 = let
> -      packageOverrides = self: super: {
> -        numpy = super.numpy_1_10;
> +  newpkgs = import pkgs.path { overlays = [ (self: super: {
> +    python38 = let
> +      packageOverrides = python-self: python-super: {
> +        numpy = python-super.numpy_1_18.3;

Typo
```
python-super.numpy_1_18.3
```
Point is incorrect, and this package does not exist. Note also that, if we add a version, we try to be as unspecific as possible. Patch version you typically do not want to pin to, but major or minor you would. This, `numpy_1_18` is a better value.

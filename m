From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: use idiomatic overlay names in the python manual example
Date: Sun, 10 May 2020 16:41:33 +0000
Message-ID: <87440.rc422668974@nixpkgs.nixlore.dev>
In-Reply-To: <87440.rc422596113@nixpkgs.nixlore.dev>
References: <87440@nixpkgs.nixlore.dev> <87440.rc422596113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87440#discussion_r422668974
X-GitHub-Login: bhipple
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

Argh, you're right.  I also don't particularly like this example, as *most of the time* we just have 1 version of a package and the "real" way you have to do it is by using `overrideAttrs` to re-fetch pypi and your `src`.  

Ideally we'd either make it the more heavyweight example (with the full `src` fetch on the chosen version), or swap it to an example showing how to do something like build pytorch with cuda (except that doesn't work at the moment and is proprietary).

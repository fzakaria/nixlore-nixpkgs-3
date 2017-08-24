From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: fixes issue #28387
Date: Thu, 24 Aug 2017 19:25:55 +0000
Message-ID: <28441.rc135108131@nixpkgs.nixlore.dev>
In-Reply-To: <28441.patch.0773416b837c@nixpkgs.nixlore.dev>
References: <28441@nixpkgs.nixlore.dev> <28441.patch.0773416b837c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28441#discussion_r135108131
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -39,6 +39,13 @@ stdenv.mkDerivation rec {
>        maintainers = [ maintainers.afldcr ];
>        platforms = platforms.unix;
>      };
> +    # This patch should be removed with next stable release.
> +    patches = [
> +      (fetchurl {

You should use `fetchpatch` here, which will canonical the patch so the hash doesn't change later (github likes to change the contents subtly, despite the semantics of the patch remaining unchanged).

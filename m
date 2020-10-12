From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 1.99.11 -> 1.99.13
Date: Mon, 12 Oct 2020 17:29:35 +0000
Message-ID: <84816.rc503436789@nixpkgs.nixlore.dev>
In-Reply-To: <84816.patch.a30600a387fa@nixpkgs.nixlore.dev>
References: <84816@nixpkgs.nixlore.dev> <84816.patch.a30600a387fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84816#discussion_r503436789
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texmacs/default.nix b/pkgs/applications/editors/texmacs/default.nix
> @@ -26,21 +26,22 @@ stdenv.mkDerivation {
> [...]
>    };
>  
> -  cmakeFlags = [
> -    # Texmacs' cmake build as of writing defaults to Qt5,
> -    # but we haven't updated to that yet.
> -    "-DTEXMACS_GUI=Qt4"
> +  patches = [
> +    (fetchpatch {

Please comment what is the patch for, and when it is likely to be not needed.

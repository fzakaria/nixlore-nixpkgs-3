From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for macos
Date: Sun, 09 Apr 2017 09:50:48 +0000
Message-ID: <24700.rc110537355@nixpkgs.nixlore.dev>
In-Reply-To: <24700.rc110520766@nixpkgs.nixlore.dev>
References: <24700@nixpkgs.nixlore.dev> <24700.rc110520766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24700#discussion_r110537355
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.14.nix b/pkgs/development/libraries/webkitgtk/2.14.nix
> @@ -32,29 +47,54 @@ stdenv.mkDerivation rec {
>  
>    # see if we can clean this up....
>  
> -  patches = [ ./finding-harfbuzz-icu.patch ];
> +  patches = [ ./finding-harfbuzz-icu.patch ]
> +  	++ optionals stdenv.isDarwin [
> +    ./PR-152650-2.patch

Alright

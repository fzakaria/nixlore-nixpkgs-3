From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoneminder: 1.32.3 -> 1.34.3
Date: Wed, 04 Mar 2020 16:21:35 +0000
Message-ID: <79488.rc387778453@nixpkgs.nixlore.dev>
In-Reply-To: <79488.rc387665492@nixpkgs.nixlore.dev>
References: <79488@nixpkgs.nixlore.dev> <79488.rc387665492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79488#discussion_r387778453
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
> @@ -78,19 +78,21 @@ let
> [...]
>  
>    patches = [
>      ./default-to-http-1dot1.patch
> -    # Explicitly link with dynamic linking library to fix build
> -    ./link-with-libdl.patch
> +    (substituteAll {
> +      src = ./0001-Don-t-use-file-timestamp-in-cache-filename.patch;
> +      srcHash = src.outputHash;

OK. I've tested and pushed a new commit for this change.

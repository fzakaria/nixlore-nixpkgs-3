From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes the lldpd service not starting on NixOS 18.09
Date: Sat, 08 Sep 2018 14:31:42 +0000
Message-ID: <46367.rc216131939@nixpkgs.nixlore.dev>
In-Reply-To: <46367.patch.8a03ec0a32f1@nixpkgs.nixlore.dev>
References: <46367@nixpkgs.nixlore.dev> <46367.patch.8a03ec0a32f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46367#discussion_r216131939
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lldpd/default.nix b/pkgs/tools/networking/lldpd/default.nix
> @@ -10,6 +10,15 @@ stdenv.mkDerivation rec {
>      sha256 = "0lgiappbjm95r1m0xyxb6gzz4izcjixknbzq3s7pbqbsmhm642s5";
>    };
>  
> +  remove_backported_patch = version != "1.0.1";
> +  patches = [
> +    # Should be removed in the version after 1.0.1 as this will be included.
> +    (fetchpatch {

Please add a short comment describing what this patch is for and/or a name.

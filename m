From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes the lldpd service not starting on NixOS 18.09
Date: Tue, 11 Sep 2018 14:40:51 +0000
Message-ID: <46367.rc216695167@nixpkgs.nixlore.dev>
In-Reply-To: <46367.rc216131922@nixpkgs.nixlore.dev>
References: <46367@nixpkgs.nixlore.dev> <46367.rc216131922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46367#discussion_r216695167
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

Great :) Don't forget to ping me once you've removed it as github doesn't always send notifications on code changes.

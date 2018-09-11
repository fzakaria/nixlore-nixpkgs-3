From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes the lldpd service not starting on NixOS 18.09
Date: Tue, 11 Sep 2018 13:19:49 +0000
Message-ID: <46367.rc216665370@nixpkgs.nixlore.dev>
In-Reply-To: <46367.rc216131922@nixpkgs.nixlore.dev>
References: <46367@nixpkgs.nixlore.dev> <46367.rc216131922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46367#discussion_r216665370
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lldpd/default.nix b/pkgs/tools/networking/lldpd/default.nix
> @@ -10,6 +10,15 @@ stdenv.mkDerivation rec {
>      sha256 = "0lgiappbjm95r1m0xyxb6gzz4izcjixknbzq3s7pbqbsmhm642s5";
>    };
>  
> +  remove_backported_patch = version != "1.0.1";

OK, good. I'll remove the extra cruft. Indeed this is from upstream and confirmed to be in the next release.

https://github.com/vincentbernat/lldpd/commit/b0ca585f627aad476604a11bd356b842c664fb84
https://github.com/vincentbernat/lldpd/commit/90a50860ebdcdeb5b7dc85790b18bed23c97ec32

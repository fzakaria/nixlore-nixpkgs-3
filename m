From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Mon, 08 Jun 2020 19:50:43 +0000
Message-ID: <85613.rc436961209@nixpkgs.nixlore.dev>
In-Reply-To: <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r436961209
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +
> +                $localhosts = array( 			// list of local interfaces
> +                  "127.0.0.1",
> +                  "localhost",
> +                );
> +
> +                $profilePath = '../share';		// Path to user profiles
> +                $profileMask = 0777;			// Mask for files and directory creation in user profiles.

Should probably be at least `0770`.

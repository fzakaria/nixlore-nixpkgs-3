From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urlscan: init at 0.8.3
Date: Sun, 23 Oct 2016 15:41:10 +0000
Message-ID: <19801.rc84598343@nixpkgs.nixlore.dev>
In-Reply-To: <19801.patch.5a634f2a6fe6@nixpkgs.nixlore.dev>
References: <19801@nixpkgs.nixlore.dev> <19801.patch.5a634f2a6fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19801#discussion_r84598343
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/urlscan/default.nix b/pkgs/applications/misc/urlscan/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    # (equivalent but less nice(?): rev = "00333f6d03bf3151c9884ec778715fc605f58cc5")
> +    sha256 = "0l40anfznam4d3q0q0jp2wwfrvfypz9ppbpjyzjdrhb3r2nizb0y";
> +  };
> +
> +  propagatedBuildInputs = [ urwid ];
> +
> +  # FIXME doesn't work with 2.7; others than 2.7 and 3.5 were not tested (yet)
> +  disabled = ! isPy35;

use `!pythonOlder "3.4"` here.

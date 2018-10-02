From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: Documented some fetch functions
Date: Tue, 02 Oct 2018 20:37:00 +0000
Message-ID: <47680.rc222102766@nixpkgs.nixlore.dev>
In-Reply-To: <47680.patch.ee079cada557@nixpkgs.nixlore.dev>
References: <47680@nixpkgs.nixlore.dev> <47680.patch.ee079cada557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47680#discussion_r222102766
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -168,12 +207,51 @@ with pkgs;
> [...]
> +
> +     Example:
> +        fetchgit {
> +          url = "git://git.ardour.org/ardour/ardour.git";
> +          rev = "ae0dcdc0c5d13483271065c360e378202d20170a";
> +          sha256 = "0mla5lm51ryikc2rrk53max2m7a5ds6i1ai921l2h95wrha45nkr";
> +        };
> +  */

It seems like the best place for this documentation would be in `../build-support/fetchgit/default.nix` so that it can be maintained along with the actual functions, no?  That decreases the risk of the documentation drifting out of sync with the implementation.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix

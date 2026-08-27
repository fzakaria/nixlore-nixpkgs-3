From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 27 Aug 2026 11:27:03 +0000
Message-ID: <525356.rc3871259045@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3871259045
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260827112703.1i7Vxlboq00j29mbDDuLwjSbqoKEBF__MuGH_hQuorM@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AutoRecon";
> +    repo = "AutoRecon";
> +    rev = "e7e98f60bdc5fb1695159c1bbcdfdf2746d30fa6";
> +    hash = "sha256-xSRfsfLRYt7jS5Jpp6fz5/Kj2DiNI3hgUbUI9w3AHkw=";
> +  };
> +
> +  postPatch = ''

A small search in the upstream code suggest these are not the only locations. Maybe you could do a treewide find-replace using `find -exec` + `sed` or something?

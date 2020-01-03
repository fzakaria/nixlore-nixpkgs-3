From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Fri, 03 Jan 2020 17:18:54 +0000
Message-ID: <76886.rc362889492@nixpkgs.nixlore.dev>
In-Reply-To: <76886.patch.1c0b00e2d1bd@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev> <76886.patch.1c0b00e2d1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r362889492
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      pytest
> +    ];
> +
> +    checkPhase = ''
> +      pytest tests/test_collections.py
> +      pytest tests/test_crypto.py
> +    '';
> +  };

personally, i would refactor this package into a `etesync.nix`, and just import it.

From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Sat, 04 Jan 2020 00:39:03 +0000
Message-ID: <76886.rc363002797@nixpkgs.nixlore.dev>
In-Reply-To: <76886.rc362889492@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev> <76886.rc362889492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r363002797
X-GitHub-Login: Valodim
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

Hi Jon, thanks for the quick review! I added all the other changes. I'm not sure how to do this one, though. Do you mean package it as a separate package, i.e. `etesync/default.nix`? Or actually have an `etesync.nix` in this one? If so, I'm not quite sure how to do that and couldn't find an example in another package to copy from.

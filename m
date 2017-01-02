From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataract: init at 1.1.0 and HEAD
Date: Mon, 02 Jan 2017 11:24:53 +0000
Message-ID: <21307.rc94310532@nixpkgs.nixlore.dev>
In-Reply-To: <21307.patch.dbf89d6dec5a@nixpkgs.nixlore.dev>
References: <21307@nixpkgs.nixlore.dev> <21307.patch.dbf89d6dec5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21307#discussion_r94310532
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cataract/build.nix b/pkgs/applications/misc/cataract/build.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "git://git.bzatek.net/cataract";
> +    inherit sha256;
> +    inherit rev;
> +  };
> +
> +  buildInputs = [ autoconf automake glib pkgconfig libxml2 exiv2 imagemagick ];

`autoreconfHook` can probably replace `autoconf` and `automake` as well as `./autogen.sh` in buildPhase. This would make `buildPhase` obsolete as well.

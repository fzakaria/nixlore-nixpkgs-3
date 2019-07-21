From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Sun, 21 Jul 2019 21:55:14 +0000
Message-ID: <64891.rc305637873@nixpkgs.nixlore.dev>
In-Reply-To: <64891.patch.f4e30f87d716@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.patch.f4e30f87d716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r305637873
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/web-media-controller/default.nix b/pkgs/applications/misc/web-media-controller/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "f1u77y";
> +    repo = pname;
> +    rev = "fcfb1d8f708b8e69bc2ab8b9bc0e2605d9ace585";
> +    sha256 = "0plknl1r3z58sl68s60z4cxlwk7z5ld09lza74x5m8knhr94vwy9";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig glib pcre json-glib gobject-introspection ];

I think `glib pcre json-glib` should be in `buildInputs`.

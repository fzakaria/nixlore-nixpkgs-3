From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 08:11:13 +0000
Message-ID: <32866.rc157958555@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc157928207@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc157928207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157958555
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  # doCheck = true;
> +
> +  nativeBuildInputs = [ autoreconfHook wrapGAppsHook pkgconfig libxmlxx3
> +    intltool yelp-tools itstool ];
> +
> +  buildInputs = [ python pygobject3 gtk3 pyatspi dbus-python xkbcomp

As vcunat mentions, unfortunately python derivations behave differently than `propagatedBuildInputs` is intended to be used.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 13:13:33 +0000
Message-ID: <32866.rc158019212@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc157928207@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc157928207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r158019212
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

You are right, adding `PYTHONPATH` to `wrapPrefixVariables` makes it work even without propagating the inputs. Though I would be wary of `PYTHONPATH` since it is passed to subprocesses, see also https://github.com/NixOS/nixpkgs/issues/22688. Not sure if it will be problem here, maybe @FRidh could suggest a better solution.

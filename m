From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pythonPackages.cairocffi:_0.7.2_=E2=86=92_0.8.0?=
Date: Mon, 26 Feb 2018 15:35:54 +0000
Message-ID: <35527.rc170631049@nixpkgs.nixlore.dev>
In-Reply-To: <35527.rc170444985@nixpkgs.nixlore.dev>
References: <35527@nixpkgs.nixlore.dev> <35527.rc170444985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35527#discussion_r170631049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairocffi/default.nix b/pkgs/development/python-modules/cairocffi/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  checkPhase = ''
> +    py.test $out/${python.sitePackages}
> +  '';
> +
> +  # FIXME: make gdk_pixbuf dependency optional
> +  # Happens with 0.7.1 and 0.7.2
> +  # OSError: dlopen() failed to load a library: gdk_pixbuf-2.0 / gdk_pixbuf-2.0-0

Thinking about it, this probably talks about the reason for patch, not an another thing to fix. I should move the `FIXME` comment elsewhere, to make it less confusing.

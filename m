From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Sat, 07 Dec 2019 08:51:38 +0000
Message-ID: <75138.rc355109693@nixpkgs.nixlore.dev>
In-Reply-To: <75138.rc355109202@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.rc355109202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r355109693
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ]; # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +
> +  patches = [
> +    ./py-override.patch # details see https://github.com/linuxmint/xapps/pull/65
> +  ];
> +
> +  buildInputs = [ glib gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala ];

Where is pygobject3 needed? I see a pygobject override, but that's just for consumers to use.

Edit: I believe [this](https://github.com/linuxmint/xapps/blob/5ac1e6b64463c2bfef60d46a4d8a1133428b54d2/status-applets/mate/mate-xapp-status-applet.py) needs it.
What I actually recommend doing is putting a wrapped version of python with the necessary dependencies in `buildInputs`.

```
(python3.withPackages(ps: with ps; [
  pygobject3
]))
```

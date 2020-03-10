From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: init at unstable-2020-03-03
Date: Tue, 10 Mar 2020 18:33:16 +0000
Message-ID: <82269.rc390527284@nixpkgs.nixlore.dev>
In-Reply-To: <82269.patch.8f164717229b@nixpkgs.nixlore.dev>
References: <82269@nixpkgs.nixlore.dev> <82269.patch.8f164717229b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82269#discussion_r390527284
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rev = "d7298cafd02232a4da3843a5e6c810cb2ccd99f4";
> +    sha256 = "0gjj8z3574dxx41d38khhq91c6g2z5jiws5k9hg0lryks97341ak";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ libusb1 hidapi wrapQtAppsHook ];
> +
> +  propagatedBuildInputs = [ hicolor-icon-theme openrazer-daemon ];

We probably don't actually need `hicolor-icon theme`; this was probably added when I was trying to figure out why the application was segfaulting

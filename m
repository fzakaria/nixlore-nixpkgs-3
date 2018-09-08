From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Sat, 08 Sep 2018 21:58:16 +0000
Message-ID: <46274.rc216141746@nixpkgs.nixlore.dev>
In-Reply-To: <46274.patch.9a859fb7f9fc@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev> <46274.patch.9a859fb7f9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#discussion_r216141746
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libratbag/default.nix b/pkgs/os-specific/linux/libratbag/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    (python3.withPackages (ps: with ps; [ evdev pygobject3 ]))
> +    meson ninja pkgconfig
> +  ];
> +
> +  buildInputs = [ glib systemd udev libevdev gitMinimal check valgrind swig ];

`gitMinimal check valgrind swig` should be in `nativeBuildInputs` or `checkInputs`.

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterlockscreen: init at 3.0.1
Date: Wed, 30 Jan 2019 22:15:26 +0000
Message-ID: <54966.rc252460419@nixpkgs.nixlore.dev>
In-Reply-To: <54966.patch.16a360099da9@nixpkgs.nixlore.dev>
References: <54966@nixpkgs.nixlore.dev> <54966.patch.16a360099da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54966#discussion_r252460419
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  })];
> +
> +  # unpack fetches and unpatcks
> +  # patch patches for i3lock to i3lock-color
> +  # install wraps the program, with all the dependencies
> +  phases = ["unpackPhase" "patchPhase" "postInstall"];
> +
> +  postInstall =

Rename `postInstall` to `installPhase` (https://nixos.org/nixpkgs/manual/#ssec-install-phase) if `make install` doesn't otherwise do something.

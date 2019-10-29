From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: init at 0.8.3
Date: Tue, 29 Oct 2019 01:53:56 +0000
Message-ID: <72209.rc339864447@nixpkgs.nixlore.dev>
In-Reply-To: <72209.patch.77e84850862c@nixpkgs.nixlore.dev>
References: <72209@nixpkgs.nixlore.dev> <72209.patch.77e84850862c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72209#discussion_r339864447
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/melonDS/default.nix b/pkgs/misc/emulators/melonDS/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ SDL2 gtk3 curl libpcap ];
> +
> +  postInstall = ''
> +    install -Dm644 romlist.bin "$out/share/melonDS/romlist.bin"

This file is needed for saving to work right, but there's currently no way to set its path without adding a patch. I include it here so that users can symlink it into their directory along with the other binaries required.

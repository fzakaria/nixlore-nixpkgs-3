From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: init at 0.8.3
Date: Tue, 29 Oct 2019 03:08:02 +0000
Message-ID: <72209.rc339877391@nixpkgs.nixlore.dev>
In-Reply-To: <72209.rc339864447@nixpkgs.nixlore.dev>
References: <72209@nixpkgs.nixlore.dev> <72209.rc339864447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72209#discussion_r339877391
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

I'm going to work on this upstream when I have time. Currently upstream makes a lot of assumptions which would make a patch a bit unclean.

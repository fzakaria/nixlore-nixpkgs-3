From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-rime: Init at 1.4.0
Date: Sun, 19 Jan 2020 14:42:59 +0000
Message-ID: <77877.rc368299207@nixpkgs.nixlore.dev>
In-Reply-To: <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
References: <77877@nixpkgs.nixlore.dev> <77877.patch.9eb7233fae30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77877#discussion_r368299207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    install -m 755 -t $out/lib/ibus-rime/ ibus-engine-rime
> +
> +    install -m 755 -d $out/share/ibus-rime
> +    install -m 755 -d $out/share/ibus-rime/icons
> +    install -m 644 -t $out/share/ibus-rime/icons/ ${src}/icons/*.png
> +  '';
> +
> +  enableParallelBuilding = true;

CMake builds in parallel by default.

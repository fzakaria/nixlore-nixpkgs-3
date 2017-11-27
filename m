From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: init at 2.2.0
Date: Mon, 27 Nov 2017 09:45:28 +0000
Message-ID: <32095.rc153146693@nixpkgs.nixlore.dev>
In-Reply-To: <32095.patch.455cef7d5eb5@nixpkgs.nixlore.dev>
References: <32095@nixpkgs.nixlore.dev> <32095.patch.455cef7d5eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32095#discussion_r153146693
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentx/default.nix b/pkgs/applications/misc/opentx/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [
> +    cmake gcc-arm-embedded
> +    python python.pkgs.pyqt4
> +    qt5.full SDL gmock

cmake should be in `nativeBuildInputs`. Where is pyqt4 used? Just adding it to `buildInputs` will usually not make it available at runtime.

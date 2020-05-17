From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 14:12:14 +0000
Message-ID: <87914.rc426266205@nixpkgs.nixlore.dev>
In-Reply-To: <87914.patch.24227ad1a93c@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.patch.24227ad1a93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426266205
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp Jamulus $out/bin/Jamulus
> +  '';
> +
> +  enableParallelBuilding = true;

Qmake already does this by default: https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes

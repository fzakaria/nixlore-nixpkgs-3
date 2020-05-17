From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 20:08:56 +0000
Message-ID: <87914.rc426299637@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426265990@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426265990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426299637
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig qmake ];
> +  buildInputs = [ qtscript libjack2 ];
> +
> +  buildPhase = ''
> +    make clean
> +    make
> +  '';

I'm not familiar with Qt development, so no idea what kind of files these are, but I guess it can be ignored here for now, since they don't appear to be present in the specified git rev (since build works & and the binary too...)

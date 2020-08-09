From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 09 Aug 2020 18:09:44 +0000
Message-ID: <87369.rc467612235@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc467559353@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc467559353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r467612235
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/urserver/default.nix b/pkgs/servers/urserver/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    libX11
> +    libXtst
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    install -m755 -D urserver $out/bin/urserver
> +    wrapProgram $out/bin/urserver --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath buildInputs}"

This doesn't work - if I remove this the service starts, but if I look into the web interface I see a bunch of errors while trying to actually use the basic remote, and indeed the cursor won't move.

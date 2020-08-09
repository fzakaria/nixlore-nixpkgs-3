From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urserver: init at 3.6.0.745
Date: Sun, 09 Aug 2020 19:32:23 +0000
Message-ID: <87369.rc467620181@nixpkgs.nixlore.dev>
In-Reply-To: <87369.rc467559353@nixpkgs.nixlore.dev>
References: <87369@nixpkgs.nixlore.dev> <87369.rc467559353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87369#discussion_r467620181
X-GitHub-Login: jonringer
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

Ah, then the server is probably shelling out some commands, I guess this is unavoidable then.

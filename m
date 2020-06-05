From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Fri, 05 Jun 2020 05:56:17 +0000
Message-ID: <88517.rc435704731@nixpkgs.nixlore.dev>
In-Reply-To: <88517.rc429905487@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.rc429905487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r435704731
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/default.nix b/nixos/modules/programs/command-not-found/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  NIX_SYSTEM = stdenv.system;
> +
> +  postInstall = ''
> +    strip $out/bin/command-not-found
> +  '';
> +
> +  buildInputs = [ sqlite ];
> +  nativeBuildInputs = [ pkgconfig ];

solved.

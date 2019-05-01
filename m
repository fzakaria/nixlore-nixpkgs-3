From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcxr: init at 0.3.3
Date: Wed, 01 May 2019 21:39:21 +0000
Message-ID: <60675.rc280226279@nixpkgs.nixlore.dev>
In-Reply-To: <60675.patch.2de35cf8eecb@nixpkgs.nixlore.dev>
References: <60675@nixpkgs.nixlore.dev> <60675.patch.2de35cf8eecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60675#discussion_r280226279
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "1apc93z9vvf6qks5x2pad45rnrj9kjl812rj78w5zmmizccp2fhf";
> +  };
> +
> +  cargoSha256 = "1pvw1jfi4p0cla4xxzgxh1jskvbmsyi4l5cimiis7093hyjs0svw";
> +  cargoPatches = [ ./cargo-lock.patch ];
> +
> +  nativeBuildInputs = [ pkgconfig zeromq ];
> +  buildInputs = [ cargo makeWrapper ];

makeWrapper should be a `nativeBuildInput`.

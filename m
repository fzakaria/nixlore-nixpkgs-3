From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: init at 100600401
Date: Tue, 25 Jun 2019 04:03:17 +0000
Message-ID: <63551.rc296997830@nixpkgs.nixlore.dev>
In-Reply-To: <63551.patch.725e2793dd1c@nixpkgs.nixlore.dev>
References: <63551@nixpkgs.nixlore.dev> <63551.patch.725e2793dd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63551#discussion_r296997830
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook preInstall
> +
> +    # Check script
> +    sed -i '3i PATH=$PATH:${lib.makeBinPath [ cifs-utils ffmpeg libav ]}' check.sh
> +    sed -i '/check_ulimit$/d' check.sh
> +
> +    # Start script
> +    sed -i '3i PATH=$PATH:${lib.makeBinPath [ alsaUtils cifs-utils ffmpeg libav ]}' start.sh

Last thing - we're getting eval errors. You need to either pass in ```lib``` or do ```stdenv.lib.makeBinPath``` here.

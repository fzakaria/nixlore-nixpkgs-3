From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gdub: init at 0.2.0
Date: Sun, 10 Jan 2021 19:34:18 +0000
Message-ID: <82989.rc554612258@nixpkgs.nixlore.dev>
In-Reply-To: <82989.patch.ca3db4d76c5d@nixpkgs.nixlore.dev>
References: <82989@nixpkgs.nixlore.dev> <82989.patch.ca3db4d76c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82989#discussion_r554612258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gdub/default.nix b/pkgs/development/tools/build-managers/gdub/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    outdir=$out/share/gdub/bin
> +    mkdir -p $outdir
> +    cp -r $src/bin/gw $outdir
> +    chmod +x $outdir/gw
> +    makeWrapper $outdir/gw $out/bin/gw \

You can just use a symlink.

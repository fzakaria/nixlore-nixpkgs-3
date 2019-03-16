From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Sat, 16 Mar 2019 04:15:38 +0000
Message-ID: <56551.rc266188503@nixpkgs.nixlore.dev>
In-Reply-To: <56551.rc263829275@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev> <56551.rc263829275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#discussion_r266188503
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trezor-cipher-key-value/default.nix b/pkgs/tools/misc/trezor-cipher-key-value/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  patchPhase = ''
> +  sed -i 's|/lib/cryptsetup/askpass|trezor-askpass|g' "main.go"
> +  '';
> +
> +  # Compile helper Askpass from debian cryptsetup package
> +  postInstall = ''
> +  gcc -pedantic -std=c99 $src/tools/askpass.c -o $bin/bin/trezor-askpass

Just prettying it up

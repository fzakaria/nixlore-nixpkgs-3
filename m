From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Sun, 10 Mar 2019 19:03:31 +0000
Message-ID: <56551.rc264053369@nixpkgs.nixlore.dev>
In-Reply-To: <56551.rc263829275@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev> <56551.rc263829275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#discussion_r264053369
X-GitHub-Login: petrkr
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

does it change working state of thing? Or it's just "pretty" thing?

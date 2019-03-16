From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Trezor luks
Date: Sat, 16 Mar 2019 04:14:50 +0000
Message-ID: <56551.rc266188490@nixpkgs.nixlore.dev>
In-Reply-To: <56551.rc263829054@nixpkgs.nixlore.dev>
References: <56551@nixpkgs.nixlore.dev> <56551.rc263829054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56551#discussion_r266188490
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trezor-cipher-key-value/default.nix b/pkgs/tools/misc/trezor-cipher-key-value/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "Pipeline utlility to encrypt/decrypt values using TREZOR device";
> +    homepage = https://www.github.com/xaionaro-go/trezorCipherKeyValue;
> +    #license = licenses.lgpl3;

Unfortunately we have to use the most restrictive license in case the author doesn't provide one, which is `licensens.unfree`. Possibly the author is willing to give it a license if you open an issue in the repo.

From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasabiwallet: init at 1.1.5
Date: Tue, 04 Jun 2019 17:09:29 +0000
Message-ID: <62629.rc290402037@nixpkgs.nixlore.dev>
In-Reply-To: <62629.rc290400032@nixpkgs.nixlore.dev>
References: <62629@nixpkgs.nixlore.dev> <62629.rc290400032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62629#discussion_r290402037
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/wasabiwallet/default.nix b/pkgs/applications/altcoins/wasabiwallet/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +				patchelf --set-rpath ${stdenv.lib.makeLibraryPath [ openssl_1_1 stdenv.cc.cc.lib xorg.libX11 curl fontconfig.lib krb5 zlib dotnet-sdk ]} $i
> +			done
> +		patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" wassabee
> +		ln -s $out/opt/${pname}/wassabee $out/bin/${pname}
> +		cp -v $desktopItem/share/applications/* $out/share/applications
> +	'';
> +
> +  meta = with stdenv.lib; {

Fixed, added linux.

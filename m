From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.7.8
Date: Tue, 28 Apr 2020 22:08:56 +0000
Message-ID: <85492.rc416953889@nixpkgs.nixlore.dev>
In-Reply-To: <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
References: <85492@nixpkgs.nixlore.dev> <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85492#discussion_r416953889
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    substituteInPlace $out/share/mailspring/resources/app.asar.unpacked/mailsync \
> +      --replace realpath ${coreutils.out}/bin/realpath
> +    substituteInPlace $out/share/mailspring/resources/app.asar.unpacked/mailsync \
> +      --replace dirname ${coreutils.out}/bin/dirname
> +
> +    ln -s $out/share/mailspring/mailspring $out/bin/mailspring
> +    ln -s ${openssl.out}/lib/libcrypto.so $out/lib/libcrypto.so.1.0.0

```suggestion
    ln -s ${openssl}/lib/libcrypto.so $out/lib/libcrypto.so.1.0.0
```

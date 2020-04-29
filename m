From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.7.8
Date: Wed, 29 Apr 2020 15:40:36 +0000
Message-ID: <85492.rc417415279@nixpkgs.nixlore.dev>
In-Reply-To: <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
References: <85492@nixpkgs.nixlore.dev> <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85492#discussion_r417415279
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +      --replace realpath ${coreutils}/bin/realpath \
> +      --replace dirname ${coreutils}/bin/dirname
> +
> +    ln -s $out/share/mailspring/mailspring $out/bin/mailspring
> +    ln -s ${openssl.out}/lib/libcrypto.so $out/lib/libcrypto.so.1.0.0
> +  '';
> +
> +  postFixup = /* sh */ ''

why the comment here?

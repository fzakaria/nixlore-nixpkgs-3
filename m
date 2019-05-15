From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpPackages: add php packages
Date: Wed, 15 May 2019 17:54:49 +0000
Message-ID: <61466.rc284378709@nixpkgs.nixlore.dev>
In-Reply-To: <61466.patch.0962aa7d544e@nixpkgs.nixlore.dev>
References: <61466@nixpkgs.nixlore.dev> <61466.patch.0962aa7d544e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61466#discussion_r284378709
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -142,6 +142,17 @@ let
> [...]
> +    version = "2.5.0";
> +    pname = "event";
> +
> +    sha256 = "1igbxla4s784z7lw1jar6pjyfn596040a52kfmawwclqf9qcvx0v";
> +
> +    configureFlags = [ "--with-event-libevent-dir=${libevent.dev}" ];
> +    nativeBuildInputs = [ pkgs.pkgconfig ];
> +    buildInputs = [ openssl libevent ];

`buildInputs = with pkgs; [ openssl libevent ];`

This would remove the need of adding openssl and libevent as arguments to the php-packages.nix file.

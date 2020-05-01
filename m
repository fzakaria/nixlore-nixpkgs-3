From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.rdkafka: init at 4.0.3
Date: Fri, 01 May 2020 20:23:55 +0000
Message-ID: <86492.rc418721883@nixpkgs.nixlore.dev>
In-Reply-To: <86492.rc418721196@nixpkgs.nixlore.dev>
References: <86492@nixpkgs.nixlore.dev> <86492.rc418721196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86492#discussion_r418721883
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -675,6 +675,26 @@ in
> [...]
> +
> +      sha256 = "1g00p911raxcc7n2w9pzadxaggw5c564md6hjvqfs9ip550y5x16";
> +
> +      buildInputs = with pkgs; [ rdkafka pcre' ];
> +
> +      postPhpize = ''
> +        substituteInPlace configure \
> +          --replace 'SEARCH_PATH="/usr/local /usr"' 'SEARCH_PATH=${pkgs.rdkafka}'

It's also more complex to read, they have had the same `SEARCH_PATH` as a result from 3.0.3 to 4.0.3, so it doesn't seem to change that much.

Also, if it would fail to build. It's easy to spot that during the package update.

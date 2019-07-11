From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] cyrus_imapd: init at 3.0.11
Date: Thu, 11 Jul 2019 10:17:52 +0000
Message-ID: <64616.rc302468977@nixpkgs.nixlore.dev>
In-Reply-To: <64616.patch.210d31b123c2@nixpkgs.nixlore.dev>
References: <64616@nixpkgs.nixlore.dev> <64616.patch.210d31b123c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64616#discussion_r302468977
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/cyrus-imapd/default.nix b/pkgs/servers/mail/cyrus-imapd/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://www.cyrusimap.org/releases/${pname}-${version}.tar.gz";
> +    sha256 = "02q2j4qkj58gz4kjs0s19j6p1d6nhdh5pzrhkilgigny7pglpcm2";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig perl ];
> +  buildInputs = [ bison flex openssl jansson cyrus_sasl icu ];

I haven't looked at the code for this project, but usually `bison` and `flex` are `nativeBuildInputs`. That isn't the case here?

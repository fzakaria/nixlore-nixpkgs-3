From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Sat, 20 Apr 2019 22:19:50 +0000
Message-ID: <54425.rc277147892@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.a2ca6ef26f31@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.a2ca6ef26f31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r277147892
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/default.nix b/pkgs/applications/version-management/sourcehut/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      # OVERRIDES
> +
> +      cryptography = super.cryptography.override {
> +        openssl = openssl_1_1;
> +      };
> +
> +      pyopenssl = super.pyopenssl.override {
> +        openssl = openssl_1_1;

Don't know whether or not this (and the one above) should be handled on `python-packages.nix`.

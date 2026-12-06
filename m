From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] purple-ssh: init at 3.35.0
Date: Sun, 06 Dec 2026 22:39:40 +0000
Message-ID: <587566.rc4819237763@nixpkgs.nixlore.dev>
In-Reply-To: <587566.patch.da45f1709211@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev> <587566.patch.da45f1709211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566#discussion_r4819237763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206223940.IO04ZYkpWxAfg9r8ga48x6WNllH5KHT1XAKk1HcZQiU@z>

> diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    makeWrapper
> +    pkg-config
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
> +
> +  # Only musl builds vendor OpenSSL upstream; use the system one here.
> +  env.OPENSSL_NO_VENDOR = 1;

That is the default by now and can be dropped.

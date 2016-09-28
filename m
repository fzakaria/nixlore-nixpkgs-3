From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Wed, 28 Sep 2016 08:25:49 +0000
Message-ID: <17670.rc80865014@nixpkgs.nixlore.dev>
In-Reply-To: <17670.patch.1852627e174c@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev> <17670.patch.1852627e174c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#discussion_r80865014
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/mist-browser.nix b/pkgs/applications/altcoins/mist-browser.nix
> @@ -0,0 +1,81 @@
> [...]
> +      ];
> +in stdenv.mkDerivation rec {
> +  name = "mist-browser-${version}";
> +  version = "0.8.3";
> +
> +  is64Bit = (stdenv.system == "x86_64-linux");
> +  platform = (if is64Bit then "linux64" else "linux32");
> +  _name = "Mist-${platform}-${_version}";

Can you use a more descriptive name? `upstream_name` or something

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Thu, 13 Oct 2016 11:16:50 +0000
Message-ID: <19508.rc83193406@nixpkgs.nixlore.dev>
In-Reply-To: <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev> <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#discussion_r83193406
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30195,4 +30233,162 @@ in modules // {
> [...]
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/e/${pname}/${name}.tar.gz";
> +      sha256 = "14j1i963jic2vncbf9k5nq1vvv8pw2zsg7yvwhm7d9c6h7qyz74k";
> +    };
> +
> +    meta = with stdenv.lib; {
> +      description = "enum/enum34 compatibility package";

I saw that `zeroconf` uses this. I've reported upstream that they should use environment markers instead in `zeroconf`
https://github.com/jstasiak/python-zeroconf/issues/87

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dnscrypt-proxy2 package.
Date: Mon, 09 Jul 2018 12:38:52 +0000
Message-ID: <43227.rc200986237@nixpkgs.nixlore.dev>
In-Reply-To: <43227.patch.656740da3b10@nixpkgs.nixlore.dev>
References: <43227@nixpkgs.nixlore.dev> <43227.patch.656740da3b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227#discussion_r200986237
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jedisct1";
> +    repo = "dnscrypt-proxy";
> +    rev = "${version}";
> +    sha256 = "0iwvndk1h550zmwhwablb0smv9n2l51hqbmzj354mcgi6frnx819";
> +  };
> +
> +  enableParallelBuilding = true;

no need to set this as it's default https://github.com/NixOS/nixpkgs/blob/92609ec9ae725da937cdca7a4dcca1129a8bb919/pkgs/development/go-modules/generic/default.nix#L7

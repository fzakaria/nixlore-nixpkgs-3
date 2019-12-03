From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: init at 3.4.2_Z7550-02501
Date: Tue, 03 Dec 2019 17:45:46 +0000
Message-ID: <74814.rc353327689@nixpkgs.nixlore.dev>
In-Reply-To: <74814.patch.ff3cb95cf97b@nixpkgs.nixlore.dev>
References: <74814@nixpkgs.nixlore.dev> <74814.patch.ff3cb95cf97b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74814#discussion_r353327689
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/hpe-ltfs/default.nix b/pkgs/tools/backup/hpe-ltfs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "3.4.2_Z7550-02501";
> +  pname = "hpe-ltfs";
> +
> +  src = fetchurl {
> +    url = "https://github.com/nix-community/hpe-ltfs/archive/${version}.tar.gz";
> +    sha256 = "0jwqpjlv92ld6v4ay3qjsjk94xq6gmk0kwdwz12bkaqaygymrcj7";
> +  };

I believe we should use `fetchFromGitHub` here.
It uses `fetchzip` which hashes the content.

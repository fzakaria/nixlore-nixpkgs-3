From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault-bin: init at 1.1.3
Date: Wed, 24 Jul 2019 10:08:40 +0000
Message-ID: <65166.rc306732382@nixpkgs.nixlore.dev>
In-Reply-To: <65166.rc306452439@nixpkgs.nixlore.dev>
References: <65166@nixpkgs.nixlore.dev> <65166.rc306452439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65166#discussion_r306732382
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "https://releases.hashicorp.com/vault/${version}/vault_${version}_linux_amd64.zip";
> +    sha256 = "293b88f4d31f6bcdcc8b508eccb7b856a0423270adebfa0f52f04144c5a22ae0";
> +  };
> +
> +  buildInputs = [ unzip ];
> +
> +  buildCommand = ''

I tried using `InstallPhase` alone but  nix-build complain abount not knowing how to unpack the archive. Adding `unpackPhase` fixes it. replacing `buildCommand` only add more unneeded steps to the build so i thing keeping it is better .

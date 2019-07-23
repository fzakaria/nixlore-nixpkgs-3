From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault-bin: init at 1.1.3
Date: Tue, 23 Jul 2019 17:53:31 +0000
Message-ID: <65166.rc306452439@nixpkgs.nixlore.dev>
In-Reply-To: <65166.patch.558cdf0e1124@nixpkgs.nixlore.dev>
References: <65166@nixpkgs.nixlore.dev> <65166.patch.558cdf0e1124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65166#discussion_r306452439
X-GitHub-Login: offlinehacker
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

It's better to define installPhase instead. Unzip should be done automatically.

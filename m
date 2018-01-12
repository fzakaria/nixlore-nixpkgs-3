From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Fri, 12 Jan 2018 13:35:28 +0000
Message-ID: <32712.rc161222477@nixpkgs.nixlore.dev>
In-Reply-To: <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev> <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#discussion_r161222477
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  buildInputs = [ git libtool ];
> +
> +  goPackagePath = "github.com/docker/notary";
> +  buildPhase = ''
> +    cd go/src/github.com/docker/notary
> +    make GITCOMMIT=${gitcommit} client

ah, you are already doing that. so only `GITUNTRACKEDCHANGES=` is missing.

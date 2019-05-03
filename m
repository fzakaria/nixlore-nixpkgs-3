From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Fri, 03 May 2019 11:26:20 +0000
Message-ID: <59111.rc280740114@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc280532447@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc280532447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280740114
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "A decentralized messaging and sharing app built on top of Secure Scuttlebutt (SSB).";
> +    longDescription = ''
> +      sea-slang for gossip - a scuttlebutt is basically a watercooler on a ship.
> +    '';
> +    homepage = https://www.scuttlebutt.nz/;
> +    license = licenses.agpl3;
> +    maintainers = with maintainers; [ thedavidmeister ];
> +    platforms = [ "x86_64-linux" ];

Looking at https://github.com/ssbc/patchwork/releases/, upstream only publishes x86_64 appimages. So if we don't compile from source, this will only work on "x86_64-linux".

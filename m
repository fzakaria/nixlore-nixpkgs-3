From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add patchwork
Date: Fri, 03 May 2019 11:10:15 +0000
Message-ID: <59111.rc280736721@nixpkgs.nixlore.dev>
In-Reply-To: <59111.rc280532447@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev> <59111.rc280532447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111#discussion_r280736721
X-GitHub-Login: asymmetric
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

I would try with the most general possible and see if Hydra/ofBorg tests fail, and then shrink the scope if they do.

Not sure this is the correct approach and maybe `with platforms; [ linux darwin ]` is enough.

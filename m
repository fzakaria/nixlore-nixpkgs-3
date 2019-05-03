From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppl-address-book: delete
Date: Fri, 03 May 2019 10:50:41 +0000
Message-ID: <60795.rc280732573@nixpkgs.nixlore.dev>
In-Reply-To: <60795@nixpkgs.nixlore.dev>
References: <60795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60795#discussion_r280732573
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -491,6 +491,13 @@ in
> [...]
>    };
>  
> +  vpim = attrs: {
> +    dontBuild = false;
> +    postPatch = ''
> +      sed 1i'# encoding: ISO-8859-1' -i lib/vpim/vcard.rb
> +    '';
> +  };

can you introduce this in another commit or PR? My future self would be confused in finding an addition like that in a deletion commit

From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Tue, 28 Apr 2020 21:23:53 +0000
Message-ID: <85776.rc416931907@nixpkgs.nixlore.dev>
In-Reply-To: <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r416931907
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fverb/default.nix b/pkgs/applications/audio/fverb/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "0ae96411e0af029821c362c30d510bbc94fecdae";
> +    sha256 = "1lcbdysaavl6ga410ybq0f35jnqgcyjymrqs48rg8n0mi513xbj5";
> +  };
> +
> +  buildInputs = [ faust2lv2 ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

Is this necessary? If so, would ``$out`` work instead?

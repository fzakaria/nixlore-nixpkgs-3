From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delly: init at 0.8.1
Date: Wed, 09 Oct 2019 22:39:13 +0000
Message-ID: <70871.rc333263578@nixpkgs.nixlore.dev>
In-Reply-To: <70871.patch.898c2c8d3139@nixpkgs.nixlore.dev>
References: <70871@nixpkgs.nixlore.dev> <70871.patch.898c2c8d3139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70871#discussion_r333263578
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/delly/default.nix b/pkgs/applications/science/biology/delly/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      export EBROOTHTSLIB=${htslib}
> +      make
> +  '';
> +
> +  installPhase = ''
> +      mkdir -p $out/bin
> +      cp src/delly $out/bin/delly    
> +      export PATH=$PATH:$out/bin/delly

What is the purpose of the `export`?

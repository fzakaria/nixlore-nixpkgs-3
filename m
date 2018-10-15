From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 02:55:12 +0000
Message-ID: <43133.rc225027315@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc225016693@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc225016693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r225027315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/plugins/oauth.nix b/pkgs/development/libraries/gsignond/plugins/oauth.nix
> @@ -0,0 +1,62 @@
> [...]
> +    json-glib
> +    libsoup
> +  ];
> +
> +  checkInputs = [ check ];
> +  doCheck = true;
> +
> +  checkPhase = ''

I'm noticing other weirdness here when using `checkInputs`. 
So I'm going to opt to not use it to lessen complexity.

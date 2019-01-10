From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 22:15:31 +0000
Message-ID: <53769.rc246941088@nixpkgs.nixlore.dev>
In-Reply-To: <53769.rc246895468@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.rc246895468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246941088
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postFixup = ''
> +        for script in "$out"/bin/*; do
> +          wrapProgram "$script" --prefix PATH : "${lib.makeBinPath [ openjdk ]}"
> +        done
> +      '';
> +
> +  buildInputs = [ unzip pkgs.makeWrapper ];

your explanation is great! would love to see it replace the wiki's...

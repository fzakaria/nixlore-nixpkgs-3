From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 20:32:24 +0000
Message-ID: <53769.rc246911009@nixpkgs.nixlore.dev>
In-Reply-To: <53769.rc246889269@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.rc246889269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246911009
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    for script in $(find . -maxdepth 1 -perm -111 -type f); do
> +      ln -s $out/$script $out/bin/$script
> +    done
> +  '';
> +
> +  postFixup = ''
> +        for script in "$out"/bin/*; do
> +          wrapProgram "$script" --prefix PATH : "${lib.makeBinPath [ openjdk ]}"

I'm sure I'm missing something basic, but I get this error: `Builder called die: Cannot wrap '/nix/store/p6mycdqcysgpkmi5rhd797ip2fssbppq-bftools-5.9.2/bin/bf.sh' because it is not an executable file`. Should I use something other than wrapProgram?

My line is `wrapProgram "$out/bin/bf.sh" --prefix PATH : "${lib.makeBinPath [ openjdk ]}"`

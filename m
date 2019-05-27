From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docear: init at 1.2.0
Date: Mon, 27 May 2019 00:43:32 +0000
Message-ID: <61817.rc287621827@nixpkgs.nixlore.dev>
In-Reply-To: <61817.patch.bd95c913b897@nixpkgs.nixlore.dev>
References: <61817@nixpkgs.nixlore.dev> <61817.patch.bd95c913b897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61817#discussion_r287621827
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/docear/default.nix b/pkgs/applications/office/docear/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share
> +    cp -R * $out/share
> +    chmod 0755 $out/share/ -R
> +
> +    # The wrapper ensures oraclejre is used
> +    echo "#!${runtimeShell}" > $out/bin/docear

You're looking for `makeWrapper` here. If you do a search on github for `makeWrapper` + `jre` I'm sure you'll find a number of examples. If not, feel free to ask for further help.

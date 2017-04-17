From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocker: init at 1.3.0
Date: Mon, 17 Apr 2017 15:25:49 +0000
Message-ID: <24966.rc111758041@nixpkgs.nixlore.dev>
In-Reply-To: <24966.patch.0171e66493d8@nixpkgs.nixlore.dev>
References: <24966@nixpkgs.nixlore.dev> <24966.patch.0171e66493d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24966#discussion_r111758041
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/rocker/default.nix b/pkgs/tools/virtualization/rocker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    tar xfz $src
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p {$bin,$out}
> +    mv rocker $bin/rocker
> +    chmod +x $bin/rocker
> +    ln -s $bin $out/bin

What is the purpose of this extra bin output?

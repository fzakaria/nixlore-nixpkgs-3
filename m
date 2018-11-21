From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marp: 0.0.13 -> 0.0.14
Date: Wed, 21 Nov 2018 10:34:45 +0000
Message-ID: <50757.rc235333504@nixpkgs.nixlore.dev>
In-Reply-To: <50757.patch.9a27ba6bbe90@nixpkgs.nixlore.dev>
References: <50757@nixpkgs.nixlore.dev> <50757.patch.9a27ba6bbe90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50757#discussion_r235333504
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/marp/default.nix b/pkgs/applications/office/marp/default.nix
> @@ -1,24 +1,30 @@
> [...]
> -      ln -s $out/lib/marp/Marp $out/bin
> +    mkdir -p $out/lib/marp $out/bin
> +    cp -r ./* $out/lib/marp
> +    ln -s $out/lib/marp/Marp $out/bin
>    '';
>  
>    postFixup = ''
> +    chmod u+x $out/bin/Marp

The default fixup phase should do that already, no?

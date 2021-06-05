From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Sat, 05 Jun 2021 20:23:23 +0000
Message-ID: <88093.rc646032339@nixpkgs.nixlore.dev>
In-Reply-To: <88093.rc646008141@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.rc646008141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r646032339
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      -i src/support.c src/swaps.c
> +  '';
> +
> +  postInstall = ''
> +    mkdir $out/bin
> +    mv $out/sbin/swapspace $out/bin/swapspace
> +    rmdir $out/sbin
> +    rm -r $out/var

I'd prefer to keep them separate because sbin should be empty and then it will fail if there's an extra executable

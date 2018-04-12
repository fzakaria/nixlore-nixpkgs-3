From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme.sh: init at 2.7.8
Date: Thu, 12 Apr 2018 20:16:55 +0000
Message-ID: <38856.rc181208625@nixpkgs.nixlore.dev>
In-Reply-To: <38856.rc181205463@nixpkgs.nixlore.dev>
References: <38856@nixpkgs.nixlore.dev> <38856.rc181205463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38856#discussion_r181208625
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/acme.sh/default.nix b/pkgs/tools/admin/acme.sh/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  phases = [ "installPhase" ];
> +
> +  installPhase = ''
> +    mkdir -p $out $out/bin $out/lib
> +    cp -R $src/* $_
> +    ln -s $out/lib/acme.sh $out/bin

I'm mostly worried about clutter and increased risk of collisions when it comes to paths linked to profile.

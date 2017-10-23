From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipget: init at 0.2.5
Date: Mon, 23 Oct 2017 02:34:17 +0000
Message-ID: <30704.rc146156597@nixpkgs.nixlore.dev>
In-Reply-To: <30704.patch.562f8313e0a6@nixpkgs.nixlore.dev>
References: <30704@nixpkgs.nixlore.dev> <30704.patch.562f8313e0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30704#discussion_r146156597
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipget/default.nix b/pkgs/applications/networking/ipget/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  extraSrcPaths = [
> +    (fetchgx {
> +      inherit name src;
> +      sha256 = "1d4w8zl5mcppn3d4bl7qdkiqlf8gi3z2a62nygx17bqpa3da8cf3";
> +    })
> +  ];
> + 
> +  goDeps = ../../../tools/package-management/gx/deps.nix;

Is it truly the same dependecies set? It looks like it would be better to ipget to have its own deps here. You can try to use go2nix to generate new deps.nix.

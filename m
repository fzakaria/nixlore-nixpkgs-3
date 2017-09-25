From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwinwrap: init at 4
Date: Mon, 25 Sep 2017 03:05:23 +0000
Message-ID: <29761.rc140681805@nixpkgs.nixlore.dev>
In-Reply-To: <29761.patch.5a9e28190cd6@nixpkgs.nixlore.dev>
References: <29761@nixpkgs.nixlore.dev> <29761.patch.5a9e28190cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29761#discussion_r140681805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xwinwrap/default.nix b/pkgs/tools/X11/xwinwrap/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    make all64
> +  '' else if stdenv.system == "i686-linux" then ''
> +    make all32
> +  '' else throw "xwinwrap is not supported on ${stdenv.system}";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv {x86_64,i386}/xwinwrap $out/bin

I don't know much about architectures, but I assume i386 is about the same as i686.

From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: init at 0.5.0
Date: Sun, 21 Jan 2018 07:01:42 +0000
Message-ID: <34096.rc162802344@nixpkgs.nixlore.dev>
In-Reply-To: <34096.patch.f08394436a4a@nixpkgs.nixlore.dev>
References: <34096@nixpkgs.nixlore.dev> <34096.patch.f08394436a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34096#discussion_r162802344
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Powerful yet simple to use screenshot software";
> +    homepage = https://github.com/lupoDharkael/flameshot;
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = stdenv.lib.platforms.all;

As indicated in the PR I have only tested this on Ubuntu. From grepping around, i get the impression that `.all` would be appropriate in this case anyway.

From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd and libndypes: init at 0.2.0dev3
Date: Mon, 27 Aug 2018 16:31:19 +0000
Message-ID: <44914.rc213035697@nixpkgs.nixlore.dev>
In-Reply-To: <44914.rc211098492@nixpkgs.nixlore.dev>
References: <44914@nixpkgs.nixlore.dev> <44914.rc211098492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44914#discussion_r213035697
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxnd/default.nix b/pkgs/development/libraries/libxnd/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  configureFlags = [ "XND_INCLUDE='-I${libndtypes}/include'"
> +                     "XND_LINK='-L${libndtypes}/lib'" ];
> +
> +  makeFlags = [ "CONFIGURE_LDFLAGS='-shared'" ];
> +
> +  meta = {
> +    description = "General container that maps a wide range of Python values directly to memory.";

Addressed. Should be ready for merging now

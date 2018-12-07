From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] podman: init at 1.0.0
Date: Fri, 07 Dec 2018 17:43:19 +0000
Message-ID: <51627.rc239889669@nixpkgs.nixlore.dev>
In-Reply-To: <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
References: <51627@nixpkgs.nixlore.dev> <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51627#discussion_r239889669
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  
> +  installPhase = ''
> +    install -Dm755 bin/podman $out/bin/podman
> +  '';
> +  
> +  preFixup = ''
> +    find $out -type f -exec remove-references-to -t ${go} -t ${stdenv.cc.cc} '{}' +
> +    find $out -type f -exec remove-references-to -t ${stdenv.glibc.dev} '{}' +

Can't you combine this in a single command? You can put ` \` at the end of line to break lines in bash if they are too long.

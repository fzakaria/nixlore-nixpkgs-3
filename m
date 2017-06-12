From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.4.4 -> 0.6.0
Date: Mon, 12 Jun 2017 11:04:33 +0000
Message-ID: <26527.rc121364570@nixpkgs.nixlore.dev>
In-Reply-To: <26527.rc121362834@nixpkgs.nixlore.dev>
References: <26527@nixpkgs.nixlore.dev> <26527.rc121362834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26527#discussion_r121364570
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -4,21 +4,32 @@ with rustPlatform;
> [...]
> +  preUnpack = ''
> +     tar -cf empty.tar -T /dev/null
> +     cp ${raw_src} ${name}.tar.gz
> +     chmod u+w ${name}.tar.gz
> +     tar -xf ${name}.tar.gz --transform=s,^,${name}/,
> +     tar -cf ${name}.tar.gz ${name}
> +     rm -rf ${name}
> +  '';

0.7 should have a "nice" tarball, so it's only a temporary measure.

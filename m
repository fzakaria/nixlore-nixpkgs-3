From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.3.2 -> 2.6
Date: Sun, 11 Feb 2018 10:22:08 +0000
Message-ID: <32799.rc167429062@nixpkgs.nixlore.dev>
In-Reply-To: <32799.patch.d440ffab7d86@nixpkgs.nixlore.dev>
References: <32799@nixpkgs.nixlore.dev> <32799.patch.d440ffab7d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32799#discussion_r167429062
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
> @@ -1,30 +1,40 @@
> [...]
>      find . -type f -exec grep -H sys.exec_prefix {} ';' | cut -d: -f1 | xargs sed -i s,sys.exec_prefix,\"$out\",
>    '';
> +
>    postInstall = ''
>      mkdir -p $out/share
> -    mv $out/lib/python2.7/site-packages/$out/share/locale $out/share
> -    rm -r $out/lib/python2.7/site-packages/nix
> +    mv $out/lib/python*/site-packages/$out/share/locale $out/share

${python.sitePackages}

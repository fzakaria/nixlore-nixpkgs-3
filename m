From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: Add sed dependency.
Date: Fri, 04 Jan 2019 00:22:47 +0000
Message-ID: <52846.rc245174559@nixpkgs.nixlore.dev>
In-Reply-To: <52846.rc243920615@nixpkgs.nixlore.dev>
References: <52846@nixpkgs.nixlore.dev> <52846.rc243920615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52846#discussion_r245174559
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fakeroot/default.nix b/pkgs/tools/system/fakeroot/default.nix
> @@ -39,6 +39,9 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  postInstall = ''
> +    sed -i -e "s#for dir in \`echo \$PATHS | sed 's/:/ /g'\`#for dir in \`echo \$PATHS | ${gnused}/bin/sed 's/:/ /g'\`#" $out/bin/fakeroot

@clefru ping

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adobe_flex_sdk: 4.0.0.14159 -> apache-flex-sdk: 4.16.1
Date: Fri, 01 Jun 2018 19:09:56 +0000
Message-ID: <41257.rc192489711@nixpkgs.nixlore.dev>
In-Reply-To: <41257.patch.98c1146c701a@nixpkgs.nixlore.dev>
References: <41257@nixpkgs.nixlore.dev> <41257.patch.98c1146c701a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41257#discussion_r192489711
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/apache-flex-sdk/default.nix b/pkgs/development/compilers/apache-flex-sdk/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    t=$out/opt/apache-flex-sdk
> +    mkdir -p $t $out/bin
> +    mv * $t
> +    rm $t/bin/*.bat
> +    for i in $t/bin/*; do
> +      b="$(basename "$i")";
> +    cat > "$out/bin/$b" << EOF
> +    #!/bin/sh

These extra  shell scripts aren't really necessary. Just use symlinks instead.

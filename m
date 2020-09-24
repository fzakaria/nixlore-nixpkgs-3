From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sapmachine: init at 13.0.1
Date: Thu, 24 Sep 2020 04:33:41 +0000
Message-ID: <72385.rc494032680@nixpkgs.nixlore.dev>
In-Reply-To: <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev> <72385.patch.7c6c457be23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385#discussion_r494032680
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mkdir -p $out/nix-support
> +    cat <<EOF >> $out/nix-support/setup-hook
> +    if [ -z "\$JAVA_HOME" ]; then export JAVA_HOME=$out; fi
> +    EOF
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://sap.github.io/SapMachine/;

Please quote URLs [per RFC 45](https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md).

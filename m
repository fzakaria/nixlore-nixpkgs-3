From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-tools: init at 1.9.0
Date: Sat, 13 Jul 2019 15:10:39 +0000
Message-ID: <64681.rc303208564@nixpkgs.nixlore.dev>
In-Reply-To: <64681.patch.5708becfabe6@nixpkgs.nixlore.dev>
References: <64681@nixpkgs.nixlore.dev> <64681.patch.5708becfabe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64681#discussion_r303208564
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/avro-tools/default.nix b/pkgs/development/tools/avro-tools/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ jre ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/java}
> +    mv $src avro-tools-${version}.jar
> +    cp avro-tools-${version}.jar $out/share/java

I'm thinking if `$out/libexec/avro-tools` would be better directory

From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Youtrack package and service
Date: Tue, 17 Apr 2018 05:39:53 +0000
Message-ID: <39008.rc181956694@nixpkgs.nixlore.dev>
In-Reply-To: <39008.rc181749304@nixpkgs.nixlore.dev>
References: <39008@nixpkgs.nixlore.dev> <39008.rc181749304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39008#discussion_r181956694
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jetbrains/youtrack.nix b/pkgs/servers/jetbrains/youtrack.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +  unpackPhase = "true";
> +
> +  installPhase = ''
> +    jar=$out/share/java/${name}.jar
> +    install -Dm444 $src $jar
> +    makeWrapper ${jre}/bin/java $out/bin/youtrack --add-flags "\$YOUTRACK_JVM_OPTS -jar $jar"

And when overwriting an entire phase, please don't forget ```runHook preInstall``` and ```runHook postInstall```.

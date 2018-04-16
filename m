From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Youtrack package and service
Date: Mon, 16 Apr 2018 14:16:51 +0000
Message-ID: <39008.rc181749304@nixpkgs.nixlore.dev>
In-Reply-To: <39008.patch.6c0806bdf0b9@nixpkgs.nixlore.dev>
References: <39008@nixpkgs.nixlore.dev> <39008.patch.6c0806bdf0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39008#discussion_r181749304
X-GitHub-Login: lukateras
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

Could as well be just:

```
  installPhase = ''
    makeWrapper ${jre}/bin/java $out/bin/youtrack --add-flags "\$YOUTRACK_JVM_OPTS -jar $src"
  '';
```

`src` could be renamed to `jar` to make more sense.

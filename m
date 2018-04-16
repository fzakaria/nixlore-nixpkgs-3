From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Youtrack package and service
Date: Mon, 16 Apr 2018 14:17:46 +0000
Message-ID: <39008.rc181749681@nixpkgs.nixlore.dev>
In-Reply-To: <39008.patch.6c0806bdf0b9@nixpkgs.nixlore.dev>
References: <39008@nixpkgs.nixlore.dev> <39008.patch.6c0806bdf0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39008#discussion_r181749681
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jetbrains/youtrack.nix b/pkgs/servers/jetbrains/youtrack.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  installPhase = ''
> +    jar=$out/share/java/${name}.jar
> +    install -Dm444 $src $jar
> +    makeWrapper ${jre}/bin/java $out/bin/youtrack --add-flags "\$YOUTRACK_JVM_OPTS -jar $jar"
> +  '';
> +
> +  meta = {

`meta = with stdenv.lib; {` would allow to omit `stdenv.lib` inside the attrset.

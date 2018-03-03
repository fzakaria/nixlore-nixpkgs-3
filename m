From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: init at 0.27.2
Date: Sat, 03 Mar 2018 14:39:31 +0000
Message-ID: <33460.rc172018727@nixpkgs.nixlore.dev>
In-Reply-To: <33460.rc169165584@nixpkgs.nixlore.dev>
References: <33460@nixpkgs.nixlore.dev> <33460.rc169165584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33460#discussion_r172018727
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  unpackPhase = "true";
> +
> +  installPhase = ''
> +    mkdir -p $out/share/java
> +    ln -s $jar $out/share/java/metabase.jar
> +    makeWrapper ${jre}/bin/java $out/bin/metabase --add-flags "-jar $out/share/java/metabase.jar"

It is probably not necessary, I am only not very Nix experienced yet.
How does `writeScriptBin` work?
I tried
```nix
  installPhase = writeScriptBin "metabase" ''
    #!/bin/sh
    exec ${jre}/bin/java -jar ${jar} "$@"
  '';
```
But it fails with `/nix/store/…/*-metabase: Is a directory`. I grepped for usage examples but could only find packages where `writeScriptBin` is used in the `let` scope for dependencies.

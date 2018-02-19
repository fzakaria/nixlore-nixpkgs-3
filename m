From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: init at 0.27.2
Date: Mon, 19 Feb 2018 20:24:31 +0000
Message-ID: <33460.rc169165584@nixpkgs.nixlore.dev>
In-Reply-To: <33460.patch.9e5ead47d6c8@nixpkgs.nixlore.dev>
References: <33460@nixpkgs.nixlore.dev> <33460.patch.9e5ead47d6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33460#discussion_r169165584
X-GitHub-Login: joachifm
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

Not important, but I wonder if creating the dir/symlink is necessary; what if you just pass `-jar $jar`?
In that case, the whole expression reduces to, basically
```nix
writeScriptBin "metabase" ''
  #! /bin/sh
  exec ${jre}/bin/java -jar ${jar} "$@"
''
```
Just something to consider.

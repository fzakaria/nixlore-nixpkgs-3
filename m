From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: init at 0.27.2
Date: Sat, 03 Mar 2018 15:08:00 +0000
Message-ID: <33460.rc172019369@nixpkgs.nixlore.dev>
In-Reply-To: <33460.rc169165584@nixpkgs.nixlore.dev>
References: <33460@nixpkgs.nixlore.dev> <33460.rc169165584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33460#discussion_r172019369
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

`writeScriptBin` is a function that given a name and text returns a derivation that produces an output comprising an executable script of that name containing that text under a `bin/` directory.

In your case, `installPhase` is supposed to be a Nix string  (which is then exported to the builder); you're instead setting it to be a Nix derivation (evaluating to a store path).

What I was suggesting was that the whole package expression would reduce, essentially, to `writeScriptBin`. That is, no `installPhase` or anything. I'm not suggesting you do literally that :)

In the context of your original expression, something like (untested)
```
installPhase = ''
  mkdir -p $out/bin
  cat >$out/bin/metabase <<EOF
  #! /bin/sh
  exec ${jre}/bin/java -jar ${jar} "$@"
  EOF
''
```
might work.

Anyway, this is not at all a blocker. Please just remove the redundant `pkgs` parameter and I'd be happy to merge as-is.

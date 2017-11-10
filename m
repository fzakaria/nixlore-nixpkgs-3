From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Fri, 10 Nov 2017 13:53:43 +0000
Message-ID: <31478.rc150239812@nixpkgs.nixlore.dev>
In-Reply-To: <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev> <31478.patch.e8c8163f336e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#discussion_r150239812
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -0,0 +1,43 @@
> [...]
> +  propagatedBuildInputs = [ jre ] ;
> +  buildInputs = [ makeWrapper ] ;
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv * $out
> +
> +    for p in $out/bin/* ; do

Nitpick: this fits better in `fixupPhase`, and you could write this as `find` expression:

```
  fixupPhase = ''
    for p in $(find $out/bin -mindepth 1 -not -name common); do
      wrapProgram $p --set JAVA_HOME ${jre}
    done
  '';
```

Better yet, you can only patch `$out/bin/common`, as it's the only script that uses `JAVA_HOME`:

```
  fixupPhase = ''
    wrapProgram $out/bin/common --set JAVA_HOME ${jre}
  '';
```

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipscan: init at 3.6.2
Date: Mon, 25 Nov 2019 22:46:31 +0000
Message-ID: <74209.rc350462789@nixpkgs.nixlore.dev>
In-Reply-To: <74209.patch.5be34790f5f9@nixpkgs.nixlore.dev>
References: <74209@nixpkgs.nixlore.dev> <74209.patch.5be34790f5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74209#discussion_r350462789
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ipscan/default.nix b/pkgs/tools/security/ipscan/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ makeWrapper jdk ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/java
> +    ln -s ${jar} ${jarPath}
> +    makeWrapper ${jre}/bin/java $out/bin/ipscan \
> +      --prefix LD_LIBRARY_PATH : "$out/lib/:${stdenv.lib.makeLibraryPath [ swt xorg.libXtst ]}" \
> +      --add-flags "-Xmx256m -Djava.library.path=${swt}/lib -cp ${jar}:${swt}/jars/swt.jar net.azib.ipscan.Main"

```suggestion
      --add-flags "-Xmx256m -cp $out/share/${pname}.jar:${swt}/jars/swt.jar net.azib.ipscan.Main
```

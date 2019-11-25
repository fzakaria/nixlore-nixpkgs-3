From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipscan: init at 3.6.2
Date: Mon, 25 Nov 2019 22:33:48 +0000
Message-ID: <74209.rc350458450@nixpkgs.nixlore.dev>
In-Reply-To: <74209.patch.5be34790f5f9@nixpkgs.nixlore.dev>
References: <74209@nixpkgs.nixlore.dev> <74209.patch.5be34790f5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74209#discussion_r350458450
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ipscan/default.nix b/pkgs/tools/security/ipscan/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  buildInputs = [ makeWrapper jdk ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/java
> +    ln -s ${jar} ${jarPath}

```suggestion
    cp $src $out/share/${pname}.jar
```

as per `doc/languages-frameworks/java.xml`, this is not something imported by other java packages, right?

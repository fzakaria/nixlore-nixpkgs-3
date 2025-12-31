From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Wed, 31 Dec 2025 00:16:37 +0000
Message-ID: <473285.rc2654345380@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2654345380
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251231001637.eCjLpKd8_NRiFs9fTc9c14RrChBL1srdc57ZlIftGKQ@z>

> diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm444 $src $out/share/jelu/jelu.jar
> +
> +    makeWrapper ${jre_headless}/bin/java $out/bin/jelu \
> +      --add-flags "-jar $out/share/jelu/jelu.jar" \
> +      --set JAVA_HOME ${jre_headless}

```suggestion
    makeWrapper ${lib.getExe jre_headless} $out/bin/jelu \
      --add-flags "-jar $out/share/jelu/jelu.jar" \
      --set JAVA_HOME ${jre_headless}
```

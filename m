From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Freetts: fix build
Date: Fri, 16 Sep 2016 15:14:17 +0000
Message-ID: <18648.rc79190073@nixpkgs.nixlore.dev>
In-Reply-To: <18648.rc79112701@nixpkgs.nixlore.dev>
References: <18648@nixpkgs.nixlore.dev> <18648.rc79112701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18648#discussion_r79190073
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetts/default.nix b/pkgs/development/libraries/freetts/default.nix
> @@ -10,7 +10,9 @@ stdenv.mkDerivation {
>    unpackPhase = ''
>      unzip $src -x META-INF/*
>    '';
> -  
> +  configurePhase = ''
> +    export JAVA_HOME=${jdk}

```
rasen@ashmalko ~/nixpkgs> cat /nix/store/5z3g5vfbcnl7n7i5xdc9aq7ghvk9p6a1-openjdk-8u122b00/nix-support/setup-hook 
if [ -z "$JAVA_HOME" ]; then export JAVA_HOME=/nix/store/5z3g5vfbcnl7n7i5xdc9aq7ghvk9p6a1-openjdk-8u122b00/lib/openjdk; fi
```

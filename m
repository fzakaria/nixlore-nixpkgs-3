From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Mon, 08 Feb 2021 08:57:36 +0000
Message-ID: <84068.rc571873836@nixpkgs.nixlore.dev>
In-Reply-To: <84068.patch.1547fedce04c@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.patch.1547fedce04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r571873836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10851,6 +10851,10 @@ in
>    scala_2_13 = callPackage ../development/compilers/scala/2.x.nix { majorVersion = "2.13"; jre = jdk8; };
>  
>    scala = scala_2_13;
> +  scala-runners = callPackage ../development/compilers/scala-runners/default.nix {
> +    coursier = callPackage ../development/tools/coursier { jre = jdk8; };

```suggestion
    coursier = coursier.override { jre = jdk8; };
```

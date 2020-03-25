From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut: 1.3.2->1.3.4
Date: Wed, 25 Mar 2020 23:33:43 +0000
Message-ID: <82626.rc398233535@nixpkgs.nixlore.dev>
In-Reply-To: <82626.patch.2341574d4ab8@nixpkgs.nixlore.dev>
References: <82626@nixpkgs.nixlore.dev> <82626.patch.2341574d4ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82626#discussion_r398233535
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -16,7 +16,8 @@ stdenv.mkDerivation rec {
>      rm bin/mn.bat
>      cp -r . $out
>      wrapProgram $out/bin/mn \
> -      --prefix JAVA_HOME : ${jdk} 
> +      --prefix JAVA_HOME : ${jdk} \

```suggestion
      --set JAVA_HOME ${jdk} \
```
JAVA_HOME is one path, not multiple ones like PATH

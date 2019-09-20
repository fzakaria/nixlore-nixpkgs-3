From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: fix darwin build
Date: Fri, 20 Sep 2019 19:50:41 +0000
Message-ID: <68963.rc326779014@nixpkgs.nixlore.dev>
In-Reply-To: <68963.patch.46b4933d31dd@nixpkgs.nixlore.dev>
References: <68963@nixpkgs.nixlore.dev> <68963.patch.46b4933d31dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68963#discussion_r326779014
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bullet/default.nix b/pkgs/development/libraries/bullet/default.nix
> @@ -40,7 +40,10 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=argument-outside-range";
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optionals stdenv.cc.isClang [

```suggestion
  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang
    "-Wno-error=argument-outside-range -Wno-error=c++11-narrowing"
  ];
```

Unlike eg. buildInputs NIX_* attributes are only used as environment variables which should be strings. While lists work sometimes it could lead to unexpected results.

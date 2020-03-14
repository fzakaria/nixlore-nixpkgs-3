From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchsvn: Fix for cross
Date: Sat, 14 Mar 2020 21:13:55 +0000
Message-ID: <82248.rc392619739@nixpkgs.nixlore.dev>
In-Reply-To: <82248.patch.2607aae93fc9@nixpkgs.nixlore.dev>
References: <82248@nixpkgs.nixlore.dev> <82248.patch.2607aae93fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82248#discussion_r392619739
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
> @@ -32,13 +38,16 @@ else
>  stdenvNoCC.mkDerivation {
>    name = name_;
>    builder = ./builder.sh;
> -  nativeBuildInputs = [ subversion glibcLocales ];
> +  nativeBuildInputs = [ subversion glibcLocales ]
> +    ++ stdenvNoCC.lib.optional sshSupport openssh;

Is this necessary, given the next line?

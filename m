From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchsvn: Fix for cross
Date: Wed, 18 Mar 2020 14:58:19 +0000
Message-ID: <82248.rc394411115@nixpkgs.nixlore.dev>
In-Reply-To: <82248.rc392619739@nixpkgs.nixlore.dev>
References: <82248@nixpkgs.nixlore.dev> <82248.rc392619739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82248#discussion_r394411115
X-GitHub-Login: Ericson2314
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

Probably not, but I sort of like to explicitly put down deps like that anyways, in case there is or will be a setup hook or something.

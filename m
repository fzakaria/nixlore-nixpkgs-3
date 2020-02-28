From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Fri, 28 Feb 2020 16:15:31 +0000
Message-ID: <81278.rc385786165@nixpkgs.nixlore.dev>
In-Reply-To: <81278.rc385594022@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev> <81278.rc385594022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#discussion_r385786165
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4876,7 +4876,7 @@ in {
>    protobuf = callPackage ../development/python-modules/protobuf {
>      disabled = isPyPy;
>      doCheck = !isPy3k;
> -    protobuf = pkgs.protobuf;
> +    protobuf = pkgs.protobuf3_8;

you shouldn't do this, because it will cause issues if someone creates an environment with both packages active. (Both will be present, but only 1 can be used. So one or more of the packages will be broken)

That shouldn't have been merged

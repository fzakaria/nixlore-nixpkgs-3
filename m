From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Fri, 28 Feb 2020 13:05:02 +0000
Message-ID: <81278.rc385683984@nixpkgs.nixlore.dev>
In-Reply-To: <81278.rc385594022@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev> <81278.rc385594022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#discussion_r385683984
X-GitHub-Login: cdepillabout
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

It looks like `mysql-connector` does this:

https://github.com/NixOS/nixpkgs/blob/ddc2f887f5f4b31128e8d4a56cb524c1d36d6fd4/pkgs/development/python-modules/mysql-connector/default.nix#L4-L22

I could do a similar thing here in `tensorflow-bin`.

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Fri, 28 Feb 2020 10:30:22 +0000
Message-ID: <81278.rc385619552@nixpkgs.nixlore.dev>
In-Reply-To: <81278.rc385594022@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev> <81278.rc385594022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#discussion_r385619552
X-GitHub-Login: FRidh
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

The Python package protobuf is not the same as top-level protobuf. It's fine to pick another top-level protobuf, but not another Python protobuf.

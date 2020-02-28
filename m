From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Fri, 28 Feb 2020 09:37:17 +0000
Message-ID: <81278.rc385594022@nixpkgs.nixlore.dev>
In-Reply-To: <81278.patch.948155c16e37@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev> <81278.patch.948155c16e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#discussion_r385594022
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

This is the hackiest thing in this PR.

`tensorflow-bin` requires `pythonPackages.protobuf-3.8` (and currently `pythonPackages.protobuf` is 3.7).

This will of course bump the protobuf version for all the other python packages using protobuf, so it might be a big change.

I don't know if this is a reasonable thing to do (although my guess is not...).

Please let me know if there is a better way to deal with this.

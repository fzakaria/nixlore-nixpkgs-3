From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Fri, 28 Feb 2020 12:42:06 +0000
Message-ID: <81278.rc385674582@nixpkgs.nixlore.dev>
In-Reply-To: <81278.rc385594022@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev> <81278.rc385594022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#discussion_r385674582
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

> I thought tensorflow-bin was given another protobuf.

This _is_ a possibility.  I could give `tensorflow-bin` a different version of `pythonPackages.protobuf` (as well as all transitive dependencies of `tensorflow-bin` that require protobuf).

However, I imagine this might cause soundness issues?  For instance, if you try to pull in both `tensorflow-bin` and `pytorch` into the same environment, and they rely on different versions of `pythonPackages.protobuf`.

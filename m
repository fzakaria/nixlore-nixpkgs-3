From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bin bash cleanup
Date: Mon, 03 Oct 2016 20:46:51 +0000
Message-ID: <19125.rc81636299@nixpkgs.nixlore.dev>
In-Reply-To: <19125.rc81603290@nixpkgs.nixlore.dev>
References: <19125@nixpkgs.nixlore.dev> <19125.rc81603290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19125#discussion_r81636299
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/ld-solaris-wrapper.sh b/pkgs/build-support/cc-wrapper/ld-solaris-wrapper.sh
> @@ -1,4 +1,4 @@
> -#!/bin/bash
> +#!@shell@

`@shell@` here would be `stdenv.shell`, yes. There's a builder/bash procedure `substituteAll infile outfile` that substitutes all `@pattern@` with the corresponding shell parameter, so if you have `$shell = "${bash}/bin/bash"` in the environment when substitution occurs, `@shell@` is substituted for that value. From Nix, you'd do something like `substituteAll { inherit (stdenv) shell; src = ./foo.sh; }`.

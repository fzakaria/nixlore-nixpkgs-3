From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Fri, 02 Mar 2018 20:22:24 +0000
Message-ID: <36228.rc171953535@nixpkgs.nixlore.dev>
In-Reply-To: <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r171953535
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,22 +1,36 @@
> [...]
>  
>    # 1. upstream refuses to support ignoring robots.txt
> -  # 2. work around requests version detection - can be dropped >v9.3
> +  # 2. fix build: https://github.com/linkcheck/linkchecker/issues/10
>    patches = [
>      ./add-no-robots-flag.patch
> -    ./no-version-check.patch
> +    ./e62e630e606a648ec2969551a74f2e68e9853f49.patch

Please use `fetchpatch` for that.

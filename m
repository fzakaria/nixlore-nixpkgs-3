From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swipl: 8.1.4 -> 8.1.15
Date: Tue, 08 Oct 2019 08:30:27 +0000
Message-ID: <70720.rc332391260@nixpkgs.nixlore.dev>
In-Reply-To: <70720.rc332389218@nixpkgs.nixlore.dev>
References: <70720@nixpkgs.nixlore.dev> <70720.rc332389218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70720#discussion_r332391260
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pakcs/default.nix b/pkgs/development/compilers/pakcs/default.nix
> @@ -4,13 +4,13 @@
> [...]
> +  name = "pakcs-2.1.2";
>  
>    # Don't switch to development release without a reason, because its
>    # source updates without version bump. Prefer current release instead.
>    src = fetchurl {
>      url = "https://www.informatik.uni-kiel.de/~pakcs/download/${name}-src.tar.gz";
> -    sha256 = "112v9ynqfbbm4x770mcfrai9v5bh7c3zn7jka80pv6v4y65r778c";
> +    sha256 = "00irjlyfh1888bnvrjg477jkfcxhd76ysh3jr13r3bx80bkih0cj";

after, changing the hash I still got:

```
NEW COMPILED LIBRARIES IN THIS ITERATION:
scripts/compile-all-libs.sh: line 24: /bin/rm: not found
```
looks like you may need to patch some commands :(

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swipl: 8.1.4 -> 8.1.15
Date: Tue, 08 Oct 2019 08:25:43 +0000
Message-ID: <70720.rc332389218@nixpkgs.nixlore.dev>
In-Reply-To: <70720.patch.3e9e1828bbe8@nixpkgs.nixlore.dev>
References: <70720@nixpkgs.nixlore.dev> <70720.patch.3e9e1828bbe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70720#discussion_r332389218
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

i got a d different hash
```suggestion
    sha256 = "0i0nprli3knc7zlp5qkqkpiq3ny36v52hnvgph376l3ajjds7wf6";
```
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
hash mismatch in fixed-output derivation '/nix/store/8s2d859g5r8d6gchcndn9alaqlf44vgy-pakcs-2.1.2-src.tar.gz':
  wanted: sha256:00irjlyfh1888bnvrjg477jkfcxhd76ysh3jr13r3bx80bkih0cj
  got:    sha256:0i0nprli3knc7zlp5qkqkpiq3ny36v52hnvgph376l3ajjds7wf6
```

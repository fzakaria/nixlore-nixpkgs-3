From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: rewrite stripHash
Date: Wed, 07 Aug 2019 22:58:17 +0000
Message-ID: <66161.rc311796566@nixpkgs.nixlore.dev>
In-Reply-To: <66161.rc311777759@nixpkgs.nixlore.dev>
References: <66161@nixpkgs.nixlore.dev> <66161.rc311777759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66161#discussion_r311796566
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -802,14 +802,17 @@ dumpVars() {
>  # Utility function: echo the base name of the given path, with the
>  # prefix `HASH-' removed, if present.
>  stripHash() {
> -    local strippedName
> +    local strippedName casematchOpt=0

I can do that, but this way is faster. I realize that the performance difference hardly matters here, but it just bugged me to fork the shell unnecessarily.

If I'm going to accept the cost of a fork, then it would actually be simpler overall to skip this and do

```bash
if ( shopt -u nocasematch; [[ "$strippedName" =~ ^[a-z0-9]{32}- ]] ); then
```

which just unsets it in the subshell.

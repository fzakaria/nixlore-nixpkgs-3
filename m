From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/etc: sanitize /etc setup script
Date: Thu, 31 May 2018 10:38:04 +0000
Message-ID: <41276.rc192057337@nixpkgs.nixlore.dev>
In-Reply-To: <41276.rc192005816@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev> <41276.rc192005816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276#discussion_r192057337
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
> @@ -3,11 +3,11 @@ source $stdenv/setup
> [...]
>  
>  set -f
> -sources_=($sources)
> -targets_=($targets)
> -modes_=($modes)
> -users_=($users)
> -groups_=($groups)
> +eval "sources_=($sources)"

So this brought to my attention that $sources actually *shouldn't* be escaped, because it's a list of paths, that when escaped don't get properly imported into the store. It also means the script is passed a list of nix store paths, which are sanitized anyway.

For the others, specifically $target, assuming we have the files `foo` and `bar baz`, it would like `'foo' 'bar baz'`, whereas previously it was `foo bar baz`.

The eval is safe, as it expands to an array literal of string literals.

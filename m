From: "dch" <dch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] now-cli: init at 11.4.6
Date: Fri, 16 Jun 2023 19:41:36 +0000
Message-ID: <48193.rc1232667317@nixpkgs.nixlore.dev>
In-Reply-To: <48193.rc224760643@nixpkgs.nixlore.dev>
References: <48193@nixpkgs.nixlore.dev> <48193.rc224760643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48193#discussion_r1232667317
X-GitHub-Login: dch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/now-cli/default.nix b/pkgs/development/web/now-cli/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    ###### zeit-pkg fixing starts here.
> +    # we're replacing plaintext js code that looks like
> +    # PAYLOAD_POSITION = '1234                  ' | 0
> +    # [...]
> +    # PRELUDE_POSITION = '1234                  ' | 0
> +    # ^-----20-chars-----^^------22-chars------^
> +    # ^-- grep points here

it's been a while but here is an alternative solution, maybe its useful
```perl
perl -pe 's/(var PAYLOAD_POSITION = .)(\d+)/$1 . ($2 + 4096)/e; s/(var PRELUDE_POSITION = .)(\\d+)/$1 . ($2 + 4096)/e;' < tailwind-freebsd-x64 > tailwind-damien
```
This relies on rpath injection causing a 4096 byte extension obviously.

works on FreeBSD.

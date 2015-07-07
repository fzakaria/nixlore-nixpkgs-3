From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] linux/stdenv: Fixups to accomodate boostrap-tools changes and ssl in fetchurl
Date: Tue, 07 Jul 2015 18:06:51 +0000
Message-ID: <8082.c119287497@nixpkgs.nixlore.dev>
In-Reply-To: <8082@nixpkgs.nixlore.dev>
References: <8082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8082#issuecomment-119287497
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always use the following hacky shell function around nix-prefetch-url:

```
prefetch-url-from() {
    local url=$(nix-instantiate --eval-only --xml --strict "${2:-.}" -A "$1".urls ${system:+--argstr system $system} | grep 'value=".*"' | sed 's^.*value="\(.*\)".*^\1^' | head)
    if test -n "$url"; then
        echo "fetching $url"
        nix-prefetch-url "$url"
    fi
}
```

To use:

```
$ cd nixpkgs
$ prefetch-from-url hello.src
```

will download the source of `hello` and print the hash on stdout.

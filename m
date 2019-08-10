From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Sat, 10 Aug 2019 09:15:07 +0000
Message-ID: <66346.c520133245@nixpkgs.nixlore.dev>
In-Reply-To: <66346@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-520133245
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`${/some/path}` copies `/some/path` to the store, whereas `${toString /some/path}` doesn't ([stackoverflow/43850371](https://stackoverflow.com/a/43850372)).

A safe option definition could look like:
```nix
{
  secretFile = mkOption {
    type = types.path;
    apply = toString;
  };
}
```
but a `types.strPath` or `types.externalPath` would be more explicit.

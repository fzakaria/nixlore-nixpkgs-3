From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-wal-receiver: add module
Date: Thu, 25 Jul 2019 15:09:09 +0000
Message-ID: <63799.c515083470@nixpkgs.nixlore.dev>
In-Reply-To: <63799@nixpkgs.nixlore.dev>
References: <63799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63799#issuecomment-515083470
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien oh shit.
```
    int = mkOptionType rec {
        name = "int";
        description = "signed integer";
        check = isInt;
        merge = mergeOneOption;
      };
```
merge function should really be `mergeEqualOption` (like it is for `bool` option). I'll open a PR, but I can't guarantee it will be merged...

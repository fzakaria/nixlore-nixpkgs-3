From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have a ton of db versions
Date: Wed, 26 Oct 2016 15:24:16 +0000
Message-ID: <19897.c256381560@nixpkgs.nixlore.dev>
In-Reply-To: <19897@nixpkgs.nixlore.dev>
References: <19897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19897#issuecomment-256381560
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no references to `db44` in nixpkgs. `db45` is used trivially (as an example) here:

```
pkgs/misc/my-env/default.nix:        buildInputs = [ libtool stdenv perl curl bzip2 openssl db45 autoconf automake zlib ];
```

and `db47` is referenced in all-packages.nix:

```
  python26 = callPackage ../development/interpreters/python/cpython/2.6 {
    db = db47;
    self = python26;
  };

  aprutil = callPackage ../development/libraries/apr-util {
    bdbSupport = true;
    db = if stdenv.isFreeBSD then db47 else db;
    # XXX: only the db_185 interface was available through
    #      apr with db58 on freebsd (nov 2015), for unknown reasons
  };
```

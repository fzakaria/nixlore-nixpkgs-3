From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request / Help building: evolution-ews
Date: Wed, 11 Sep 2019 23:24:22 +0000
Message-ID: <67281.c530603111@nixpkgs.nixlore.dev>
In-Reply-To: <67281@nixpkgs.nixlore.dev>
References: <67281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67281#issuecomment-530603111
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses pkg-config to find the directory. Unfortunately CMake does not support [proper variable handling](https://gitlab.kitware.com/cmake/cmake/issues/19632), so you will need to override the variable manually using environment variable.

For example, if you see

```cmake
pkg_check_variable(ebook_backenddir libedata-book-1.2 backenddir)
```

you can set the override environment variable as suggested in `pkg-config(1)` section ENVIRONMENT VARIABLES:

```nix
PKG_CONFIG_LIBEDATA_BOOK_1_2_BACKENDDIR = "${placeholder "out"}/lib/evolution-data-server/addressbook-backends";
```

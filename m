From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.10.2 -> 2.11
Date: Thu, 29 Mar 2018 19:21:54 +0000
Message-ID: <37979.c377344356@nixpkgs.nixlore.dev>
In-Reply-To: <37979@nixpkgs.nixlore.dev>
References: <37979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37979#issuecomment-377344356
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked and this seems to be the case for ArchLinux's newsboat v2.11 as well.
@ryantm Maybe you should update you version checks. The output of `newsvoat -v` is
```
newsboat 2.10.2 - https://newsboat.org/
Copyright (C) 2006-2015 Andreas Krennmair
Copyright (C) 2015-2018 Alexander Batischev
Copyright (C) 2006-2017 Newsbeuter contributors
Copyright (C) 2017-2018 Newsboat contributors

Newsboat is free software licensed under the MIT License. (Type `newsboat -vv' to see the full text.)
It bundles JSON for Modern C++ library, licensed under the MIT License: https://github.com/nlohmann/json

newsboat 2.10.2
System: Linux 4.15.12 (x86_64)
Compiler: g++ 7.3.0
ncurses: ncurses 6.1.20180127 (compiled with 6.1)
libcurl: libcurl/7.58.0 OpenSSL/1.0.2o zlib/1.2.11 libssh2/1.8.0 nghttp2/1.24.0 (compiled with 7.58.0)
SQLite: 3.22.0 (compiled with 3.22.0)
libxml2: compiled with 2.9.7
```
There is indeed a `2.11` in there but you could for example also check if the old version is present or adapt your regex.

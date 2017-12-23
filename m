From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratox: 0.2.1 -> 0.4
Date: Sat, 23 Dec 2017 23:15:52 +0000
Message-ID: <32417.c353753571@nixpkgs.nixlore.dev>
In-Reply-To: <32417@nixpkgs.nixlore.dev>
References: <32417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32417#issuecomment-353753571
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe some DHT nodes were offline when I tested it.

The first 2 or 3 it tried were inaccessible, but it kept retrying and was able to connect.

> But I don't see how propagating those things as in the original patchset could hurt. I could be used to simplify other expressions using `libtoxcore` that do link those libraries (e.g. qTox) and then `ratox`

In general packages should declare all their direct dependencies because it prevents breakage when implicit but necessary dependencies are no longer transitively included. In particular, qtox does `#include <sodium.h>` and hence depends on `libsodium`, but it does not directly depend on `libmsgpack` so it does not declare this dependency. `ratox` directly depends on neither (except in the attempt to link with them) and does not need to declare them.

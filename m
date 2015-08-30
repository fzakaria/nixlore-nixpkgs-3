From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] policycoreutils: fix i686-linux compilation error
Date: Sun, 30 Aug 2015 01:06:17 +0000
Message-ID: <9544.c136067965@nixpkgs.nixlore.dev>
In-Reply-To: <9544@nixpkgs.nixlore.dev>
References: <9544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9544#issuecomment-136067965
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.If you give `%lu` to `printf`, the corresponding argument should _always_ be an `unsigned long`. Passing a `size_t` only happens to trigger a warning on `i686-linux`, but the patch makes better code regardless of platform.

From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs/iojs fails to build with libreSSL
Date: Fri, 29 Jun 2018 02:49:22 +0000
Message-ID: <20499.c401231636@nixpkgs.nixlore.dev>
In-Reply-To: <20499@nixpkgs.nixlore.dev>
References: <20499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20499#issuecomment-401231636
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is, I think. I tried building `nodejs-8_x` with `libressl` and got a build failure around the SSL parts.

I also tried building `nodejs-10_x` and saw that it somehow didn't take my override, but pulled in actual `openssl`. I'm not entirely clear on how it managed that, but the build appeared to complete fine in this case.

In any case, looking at the upstream `nodejs` Issue tracker, `libressl` seems to still be very much unsolved.

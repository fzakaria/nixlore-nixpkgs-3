From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Thu, 01 Aug 2019 12:37:20 +0000
Message-ID: <64195.c517268238@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-517268238
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

liblapack needed to be built with shared library support (`BUILD_SHARED_LIBS=ON`), after that, sundials was able to use everything just fine from only `liblapack`, without `openblas` involved. I guess the previous segfaults were mostly due to us using incompatible libraries there.

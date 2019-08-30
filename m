From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxdiff: drop the old qt4 version in favour of qt5
Date: Fri, 30 Aug 2019 11:17:05 +0000
Message-ID: <67498.c526563578@nixpkgs.nixlore.dev>
In-Reply-To: <67498@nixpkgs.nixlore.dev>
References: <67498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67498#issuecomment-526563578
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why build-time ```sourceRoot``` is any different from doing ```cd src``` in preConfigure?

Because if we set ```sourceRoot```, only the ```src``` directory gets copied over to the build directory so we no longer have access to the README that needs copying in at install time. Additionally, we would have to patch the make files to not place the output in ```../bin```.

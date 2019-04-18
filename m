From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: Cross compiled simple C++ application depends on gcc & host libs
Date: Thu, 18 Apr 2019 17:44:53 +0000
Message-ID: <58981.c484609801@nixpkgs.nixlore.dev>
In-Reply-To: <58981@nixpkgs.nixlore.dev>
References: <58981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58981#issuecomment-484609801
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `sotruss` is possibly the weak link. It's a bash script, so it depends on bash, but as part of `glibc-2.27-armv7l-unknown-linux-gnueabihf-dev`, it should probably depend on something like `bash-4.4-p23-armv7l-unknown-linux-gnueabihf` instead of the host bash.

However, `hello-cpp` is just a binary, so it shouldn't really need the `-dev` package in the first place.

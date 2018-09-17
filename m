From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Mon, 17 Sep 2018 18:40:17 +0000
Message-ID: <46773.c422125169@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#issuecomment-422125169
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'm glad someone is also working with Mingw.

I think we can actually set this up for all CMake builds. Reading the documentation, it looks like by default CMAKE_SYSTEM_NAME is set to CMAKE_HOST_SYSTEM_NAME (which awkwardly is a different kind of "host" compared to the one in Nixpkgs): https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_NAME.html

The only thing is keeping track of ```uname -s``` output for each system. @Ericson2314 is the something we can do? (otherwise we can probably just map "kernel" to system name).

https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L32-L33

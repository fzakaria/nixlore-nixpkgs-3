From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fortune-mod update from 1.99.1 to 2.6.2
Date: Sun, 03 Feb 2019 08:58:27 +0000
Message-ID: <55107.c460034523@nixpkgs.nixlore.dev>
In-Reply-To: <55107@nixpkgs.nixlore.dev>
References: <55107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55107#issuecomment-460034523
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CMake Warning at cmake/shlomif_common_bootstrap.cmake:7 (MESSAGE):
  Could not find Shlomif_Common.cmake - you can find it here:
  https://bitbucket.org/shlomif/shlomif-cmake-modules/overview ; trying to
  download it for you.
Call Stack (most recent call first):
  CMakeLists.txt:3 (INCLUDE)
```
cmake is trying to download things at build-time, and nix is blocking network access
cmake then silently omits the network error, and tries to use the file it doesnt have

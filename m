From: "hesselink" <hesselink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake fails to build without XCode installed
Date: Tue, 02 Dec 2014 15:53:50 +0000
Message-ID: <5206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5206
X-GitHub-Login: hesselink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only have the XCode command line tools installed, not XCode itself. This causes `cmake` to fail to build with

```
CMake Error at Modules/Platform/Darwin.cmake:211 (message):
  CMAKE_OSX_DEPLOYMENT_TARGET is '10.9' but CMAKE_OSX_SYSROOT:

   ""

  is not set to a MacOSX SDK with a recognized version.  Either set
  CMAKE_OSX_SYSROOT to a valid SDK or set CMAKE_OSX_DEPLOYMENT_TARGET to
  empty.
```

I've managed to build it by patching `Modules/Platform/Darwin.cmake` to unset `CMAKE_OSX_DEPLOYMENT_TARGET`. I've found a [similar issue on the macports trac](https://trac.macports.org/ticket/44581). They resorted to a [similar fix](https://trac.macports.org/changeset/127220): disabling the check if the deployment target wasn't explicitly set to something different from the current platform.

Should I make a pull request with that fix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5206

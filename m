From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsignal-protocol-c: 2.3.2 -> 2.3.3
Date: Fri, 10 Apr 2020 07:19:07 +0000
Message-ID: <83736.r391302815@nixpkgs.nixlore.dev>
In-Reply-To: <83736@nixpkgs.nixlore.dev>
References: <83736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83736#pullrequestreview-391302815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in dino
```
builder for '/nix/store/va1zd7662idn8fp8z5yjl8wpry93lisc-dino-0.1.0.drv' failed with exit code 1; last 10 log lines:
    required is exact version "2.3.2" (found
    /nix/store/jfzmm0xzrbd2agq1f3r4a71s3hg84bi7-libsignal-protocol-c-2.3.3/lib/libsignal-protocol-c.so)
  Call Stack (most recent call first):
    /nix/store/cmriqbxnpcgmbll06pnl1h3va08x2xvr-cmake-3.16.5/share/cmake-3.16/Modules/FindPackageHandleStandardArgs.cmake:391 (_FPHSA_FAILURE_MESSAGE)
    cmake/FindSignalProtocol.cmake:9 (find_package_handle_standard_args)
    plugins/signal-protocol/CMakeLists.txt:35 (find_package)


  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
cannot build derivation '/nix/store/2798y07hqqykqnw38dkzfilxjnyq8cg0-env.drv': 1 dependencies couldn't be built
[4 built (1 failed), 13 copied (46.3 MiB), 20.9 MiB DL]
error: build of '/nix/store/2798y07hqqykqnw38dkzfilxjnyq8cg0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83736
1 package failed to build:
dino

3 packages built:
libsignal-protocol-c profanity psi-plus
```

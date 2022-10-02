From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No in-build execution for CMake managed builds
Date: Sun, 02 Oct 2022 12:14:57 +0000
Message-ID: <22060.c1264629084@nixpkgs.nixlore.dev>
In-Reply-To: <22060@nixpkgs.nixlore.dev>
References: <22060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22060#issuecomment-1264629084
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What actually is the root cause of the `# RPATH of binary ... contains a forbidden reference to /build/` error? I can't seem to find any examples where that has been fixed without setting `-DCMAKE_SKIP_BUILD_RPATH=ON`.

AFAIK, it's due to bad cmake code in upstream projects. If the cmake code installs binaries with `install(FILES ...)` or `install(DIRECTORY ...)`, instead of the proper `install(TARGETS ...)`, then cmake will not fixup the rpath in the binaries inside the install tree. The nixpkgs setup-hook [audit-tmpdir.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/audit-tmpdir.sh) then detects the bad rpath reference and emits `RPATH of binary $i contains a forbidden reference to $TMPDIR/"`.

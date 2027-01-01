From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ananicy-cpp
Date: Fri, 01 Jan 2027 16:37:15 +0000
Message-ID: <555904.c8285739158@nixpkgs.nixlore.dev>
In-Reply-To: <555904@nixpkgs.nixlore.dev>
References: <555904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555904#issuecomment-8285739158
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already fixed on master by #552211 (upstream MR ananicy-cpp!43), which adds the missing `<cstring>`, `<cstdint>`, and `<unistd.h>` includes.

I verified a forced rebuild of `ananicy-cpp` from current master on `x86_64-linux` succeeds with the current `clangStdenv` and glibc 2.44 (`withBpf = true`). The report appears to be from an older nixpkgs revision (metadata shows `2026.06.16`), so this issue can be closed.

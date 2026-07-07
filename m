From: "stanpapa" <stanpapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.11.2 -> 2.14.1
Date: Tue, 07 Jul 2026 06:23:34 +0000
Message-ID: <537092.c4900791485@nixpkgs.nixlore.dev>
In-Reply-To: <537092@nixpkgs.nixlore.dev>
References: <537092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537092#issuecomment-4900791485
X-GitHub-Login: stanpapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260707062334.JWSdo0JIGhNlRT7SJG3QKx86A8qewuyE0BV5Iy5l42c@z>

There were a couple of hiccups with this update:
1. libint 2.13.1 contains a bug that prevents library files from being installed properly on 64-bit linux. This is fixed with the patch and is only temporary.
2. Libint's CMake harness does not support `CMAKE_INSTALL_LIBDIR` to be an absolute path, hence the manual overwrite of it to `lib`. This addition is permanent, unless this behaviour is changed.
3. `basis.h` contains a hard-coded path to the default basis set directory. For some reason, 2 basis.h were generated. The one in the proper `include/` tree contained a reference to the sandboxed nix build directory. The other in `$out$out/include/libint/basis.h` contained the correct path. As a fix, I've replaced the former with the latter. I think this is due to the way nix-build configures CMake. When I compiled libint without nix-build, basis.h was correct right away. Unfortunately, I haven't been able to configure the derivation to install basis.h in the correct location right away.

Please let me know if you can think of better solutions.

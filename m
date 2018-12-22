From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sat, 22 Dec 2018 22:38:23 +0000
Message-ID: <52419.c449601854@nixpkgs.nixlore.dev>
In-Reply-To: <52419@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#issuecomment-449601854
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright it seems like it might be due to an RPATH issue since it seems to use the `libgcc_s.so.1` from `glibc` over `gcc`. The interpreter looks to be fine. Any idea on how to put `gcc` on a higher priority than `glibc` for `autoPatchelfHook`? Tried adding `gcc` as a build input and manually patching it afterwards with `patchelf --set-rpath "${lib.makeLibraryPath[gcc]}:$(patchelf --print-rpath $out/lib/vscode/${executableName})"`.

From old to `autoPatchelfHook`, `libgcc_s.so.1 => /nix/store/x6inizi5ahlyhqxxwv1rvn05a25icarq-gcc-7.3.0-lib/lib/libgcc_s.so.1 (0x00007f70c248b000)` to `libgcc_s.so.1 => /nix/store/xdsjx0gba4id3yyqxv66bxnm2sqixkjj-glibc-2.27/lib/libgcc_s.so.1 (0x00007f5b88498000)`.

Used `gcc-unwrapped` but still the same problem, though if I keep the `patchelf` used originally for the executable everything works fine.

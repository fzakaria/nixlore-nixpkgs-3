From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiaki, chiaki-ng: run the wrapped nanopb generator directly
Date: Tue, 15 Dec 2026 17:24:36 +0000
Message-ID: <599542.r6356509355@nixpkgs.nixlore.dev>
In-Reply-To: <599542@nixpkgs.nixlore.dev>
References: <599542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599542#pullrequestreview-6356509355
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Built `chiaki` (aarch64-darwin, x86_64-linux) and `chiaki-ng` (x86_64-linux) from this branch; both generate `takion.pb.{c,h}` with the system nanopb (no bundled `protobuf-nanopb` objects are built), and `nanopb.tests` still pass.

Optional nit: both packages leave `CHIAKI_USE_SYSTEM_NANOPB` at its `AUTO` default. If nanopb ever stops being found, CMake falls back to the bundled copy and the patched command would try to execute the bundled `nanopb_generator.py` directly. Pinning it, e.g. `(lib.cmakeBool "CHIAKI_USE_SYSTEM_NANOPB" true)`, would turn that into a clear configure error instead.

Added `backport release-26.11`, since #599050 would otherwise break both packages on 26.11; the two backports should land together.

Reviewed-by: kalbasit <kalbasit@users.noreply.github.com>

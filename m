From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restoring OpenCL support in Mesa
Date: Mon, 10 Jun 2019 06:25:58 +0000
Message-ID: <62933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62933
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs packages Mesa (maintained by @vcunat), which has a reasonable operational OpenCL implementation that works at least on AMD GPUs (and whose OpenGL implementation is probably better than AMDs proprietary one).  Unfortunately, OpenCL support was explicitly removed from the package in d21b6702a3fae4c0c5003b08741f1a1d4d6c815a by @edolstra, apparently to remove dependency bloat (I guess the reason is that OpenCL needs an entire C compiler frontend at runtime).

I'm a Nix novice, but I've poked around a bit to see how to fix this.  First, libclc must be updated to work at all ([already made a pull request](https://github.com/NixOS/nixpkgs/pull/62890)).  Then, reverting (in spirit) d21b6702a3fae4c0c5003b08741f1a1d4d6c815a makes the derivation at least compile the OpenCL bits again, most importantly `libMesaOpenCL.so` (a whopping 53MiB file!).  The mesa package already contains a separate output "drivers" that depends on LLVM, so perhaps the OpenCL bits could be moved there?  Alternatively, a new "opencl" output could be made.

There is one more problem.  OpenCL specifies a directory `/etc/OpenCL/vendors`, which should contain text files containing names of ICDs (for example `libMesaOpenCL.so`).  In Nix, this is instead `/run/opengl-driver/etc/OpenCL/vendors`.  I don't understand how to make stuff available there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62933

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson: Consider switching builder to backend-agnostic compile command
Date: Fri, 17 Apr 2020 13:32:38 +0000
Message-ID: <85441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85441
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Meson 0.54.0 (PR at #85349) introduces a [backend-agnostic compile command](https://mesonbuild.com/Release-notes-for-0-54-0.html#backend-agnostic-compile-command).

That means you can run `meson compile -C builddir`, instead having to rely on the internal choice of `ninja` as the compile command. This is similar to how `CMake` does it with its `cmake --build`, and probably a good choice.

We should consider using this in all packages instead of depending on both `ninja` and `meson` in packages that build with Meson.

We should probably do it 1 release later than the one that introduces Meson 0.54.0 (so, probably for 21.03), as to not disturb people who use overrides or so made specific to `ninja`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85441

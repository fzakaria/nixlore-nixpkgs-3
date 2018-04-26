From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson: cc.find_library doesn't work
Date: Thu, 26 Apr 2018 12:29:42 +0000
Message-ID: <39547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39547
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/mesonbuild/meson/issues/217 and https://github.com/NixOS/nixpkgs/pull/39534. 

The issue is that unlike autoconf, meson does not automatically discover build inputs' `/lib`. This should be fixable via something like `LIBRARY_PATH = stdenv.lib.makeLibraryPath buildInputs;` inside the meson hook but I'm not entirely sure what implications of that would be.

/cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39547

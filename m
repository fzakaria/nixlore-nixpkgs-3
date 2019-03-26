From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch meson to buildtype=plain
Date: Tue, 26 Mar 2019 00:05:21 +0000
Message-ID: <58310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release buildtype adds custom flags to the compiler, reducing our control over builds (removed debugging info, changed optimization level, see http://mesonbuild.com/Quick-guide.html#using-meson-as-a-distro-packager and http://mesonbuild.com/Running-Meson.html#configuring-the-build-directory).

We will need to verify whether everything (`CFLAGS` env var vs `-Dc_args` arg, cross-compilation) still works.

cc @worldofpeace @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58310

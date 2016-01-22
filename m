From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gobject-introspection: Use absolute shared library paths
Date: Fri, 22 Jan 2016 21:57:41 +0000
Message-ID: <12558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12558
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far only `.la` files get correctly converted to absolute paths in the GIR file. However if there are `.so` files which depend on a particular library using GI, they still get only the basename of the `.so` file.

This improves on the existing `absolute_shlib_path.patch` not only figuring out the absolute path of `.so` files but also falling back on the absolute path of `$out/lib` (or `$lib/lib` with multiple outputs) of the current build.

With this, we should no longer need to resort to setting `LD_LIBRARY_PATH` for all programs that use GI libraries.

I have only done very limited testing and I'm not using Gnome, nor do I use OS X, so I don't know whether this will cause problems on any of these environments.

Cc: @lethalman and anyone who can test on Darwin :-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12558
base-commit: ecc48af0ce20e24a7e4d56e663f5752d69384644

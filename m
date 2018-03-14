From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emscripten: fixup path used for 'python', fixes zlib! \o/
Date: Wed, 14 Mar 2018 20:22:48 +0000
Message-ID: <37022.patch.b1ebc5730a12@nixpkgs.nixlore.dev>
In-Reply-To: <37022@nixpkgs.nixlore.dev>
References: <37022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37022/commits/b1ebc5730a128e221a8458242c079aea700fbe94
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

( emscriptenPackages.zlib )
---
 pkgs/development/compilers/emscripten/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index c96e1bc8ac49..e7cb130887f4 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation {
     sed -i -e "s,EM_CONFIG = '~/.emscripten',EM_CONFIG = '$out/${appdir}/config'," $out/${appdir}/tools/shared.py
     sed -i -e 's,^.*did not see a source tree above the LLVM.*$,      return True,' $out/${appdir}/tools/shared.py
     sed -i -e 's,def check_sanity(force=False):,def check_sanity(force=False):\n  return,' $out/${appdir}/tools/shared.py
+    substituteInPlace $out/${appdir}/tools/python_selector.py --replace "'python2'" "'${python}/bin/python'"
+    substituteInPlace $out/${appdir}/tools/shared.py --replace 'python %s' '${python}/bin/python %s'
     # fixes cmake support
     sed -i -e "s/print \('emcc (Emscript.*\)/sys.stderr.write(\1); sys.stderr.flush()/g" $out/${appdir}/emcc.py
     mkdir $out/bin

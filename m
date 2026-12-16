From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.bgutil-ytdlp-pot-provider: add support for using deno
Date: Wed, 16 Dec 2026 22:09:31 +0000
Message-ID: <603427.patch.70ed5237f482@nixpkgs.nixlore.dev>
In-Reply-To: <603427@nixpkgs.nixlore.dev>
References: <603427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603427/commits/70ed5237f482f5774e2b3703fd30768a1908f963
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216220931.4UyBXsMFtVOIArU0FNsAKjXs3D7KyYKVwu4PV7ADdNk@z>

While the package brings everything to run with node, its way of running
with deno uses the source typescript files. This commit copies the
required files to the output, for negligible output size increase.
It can be used by properly specifying `--plugin-dirs` and the
`youtubepot-bgutilscript:server_home` extractor-arg, as well as ensuring
deno is in path or specified with --js-runtimes deno:[path].

Full example cmdline (one might need to add a web/tv yt-dlp client to
see it actually used):
```
yt-dlp --plugin-dirs ${pkgs.python3Packages.bgutil-ytdlp-pot-provider}/lib/${pkgs.python3.libPrefix}/ --extractor-args youtubepot-bgutilscript:server_home=${pkgs.python3Packages.bgutil-ytdlp-pot-provider}/share/bgutil-ytdlp-pot-provider/ --js-runtimes deno:${pkgs.deno}
```

Nodejs is still pulled in, as build dependency, but also as shebang for
node_modules dependencies and the wrapper script (for running the PO
token provider in server mode).
---
 .../python-modules/bgutil-ytdlp-pot-provider/default.nix       | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
index bddbd0037b75..1327a6463c4e 100644
--- a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
+++ b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
@@ -69,7 +69,8 @@ buildPythonPackage rec {
     cd ..
 
     mkdir -p $out/share/bgutil-ytdlp-pot-provider/
-    cp -r server/{build,node_modules} $out/share/bgutil-ytdlp-pot-provider/
+    cp -r server/{src,build,node_modules,package.json,deno.json,deno.lock} $out/share/bgutil-ytdlp-pot-provider/
+
     makeWrapper ${lib.getExe nodejs} $out/bin/bgutil-ytdlp-pot-provider \
       --add-flags $out/share/bgutil-ytdlp-pot-provider/build/main.js
 

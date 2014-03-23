From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: install icudtl.dat when present
Date: Sun, 23 Mar 2014 17:51:29 +0000
Message-ID: <2016.patch.07db09499c1d@nixpkgs.nixlore.dev>
In-Reply-To: <2016@nixpkgs.nixlore.dev>
References: <2016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2016/commits/07db09499c1df6d70e053e736f4614ea138a8d87
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In version >=34, the file icudtl.dat is mmap'd at runtime rather than
compiled into the chromium executable. It should reside in the same
directory as the executable.
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index baf67371769d..8f9286945736 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -248,6 +248,8 @@ in stdenv.mkDerivation rec {
     cp -v "${buildPath}/"*.pak "${libExecPath}/"
     cp -vR "${buildPath}/locales" "${buildPath}/resources" "${libExecPath}/"
     cp -v ${buildPath}/libffmpegsumo.so "${libExecPath}/"
+    [ -f "${buildPath}/icudtl.dat" ] && \
+        cp -v "${buildPath}/icudtl.dat" "${libExecPath}/"
 
     cp -v "${buildPath}/chrome" "${libExecPath}/${packageName}"
 

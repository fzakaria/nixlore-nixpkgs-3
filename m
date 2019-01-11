From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] DONTMERGE: fetchurl: add debug
Date: Fri, 11 Jan 2019 00:20:49 +0000
Message-ID: <53787.patch.7989a038e57c@nixpkgs.nixlore.dev>
In-Reply-To: <53787@nixpkgs.nixlore.dev>
References: <53787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53787/commits/7989a038e57cd6edc980256df671c20846459623
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index c4bfd3152a18..2f43fae790ad 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -33,6 +33,8 @@ tryDownload() {
 
     success=
 
+    if echo "$url" | grep -v softwareheritage; then break; fi
+
     # if we get error code 18, resume partial download
     while [ $curlexit -eq 18 ]; do
        # keep this inside an if statement, since on failure it doesn't abort the script
@@ -79,6 +81,7 @@ tryHashedMirrors() {
     fi
 
     for mirror in $hashedMirrors; do
+        echo $outputHash
         # TODO: handle other hash types
         outputHash_base16="$outputHash"
         if [ "$outputHashAlgo" == "sha256" ] && [ "$(echo -n $outputHash | wc -m)" -ne 64 ]; then

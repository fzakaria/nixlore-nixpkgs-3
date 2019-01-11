From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fetchurl: don't convert if sha256 hash is already in base16
Date: Fri, 11 Jan 2019 00:20:48 +0000
Message-ID: <53787.patch.e9d5dc85d00e@nixpkgs.nixlore.dev>
In-Reply-To: <53787@nixpkgs.nixlore.dev>
References: <53787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53787/commits/e9d5dc85d00edc65940d573649f43999454bff4f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/builder.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 03fd6aa46e71..c4bfd3152a18 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -79,8 +79,11 @@ tryHashedMirrors() {
     fi
 
     for mirror in $hashedMirrors; do
-        # TODO: detect hash format
-        outputHash_base16="$(base32to16 "$outputHash")"
+        # TODO: handle other hash types
+        outputHash_base16="$outputHash"
+        if [ "$outputHashAlgo" == "sha256" ] && [ "$(echo -n $outputHash | wc -m)" -ne 64 ]; then
+            outputHash_base16="$(base32to16 "$outputHash")"
+        fi
         url="$(echo -n "$mirror" | sed -e "s/@outputHashAlgo@/$outputHashAlgo/g" -e "s/@outputHash@/$outputHash/g" -e "s/@outputHash_base16@/$outputHash_base16/g")"
         if "${curl[@]}" --retry 0 --connect-timeout "${NIX_CONNECT_TIMEOUT:-15}" \
             --fail --silent --show-error --head "$url" \

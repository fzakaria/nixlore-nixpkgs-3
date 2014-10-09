From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: Fix handling spaces in 'substitute'
Date: Thu, 09 Oct 2014 19:16:59 +0000
Message-ID: <4444.patch.4ef360e0139f@nixpkgs.nixlore.dev>
In-Reply-To: <4444@nixpkgs.nixlore.dev>
References: <4444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4444/commits/4ef360e0139fdf52082454679c45034397e258ff
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index ea2ea947b505..338f146f43af 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -339,7 +339,7 @@ substitute() {
     local n p pattern replacement varName content
 
     # a slightly hacky way to keep newline at the end
-    content="$(cat $input; echo -n X)"
+    content="$(cat "$input"; echo -n X)"
     content="${content%X}"
 
     for ((n = 2; n < ${#params[*]}; n += 1)); do

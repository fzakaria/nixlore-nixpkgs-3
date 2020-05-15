From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] manual: Add documentation for regenGoMod
Date: Fri, 15 May 2020 02:02:32 +0000
Message-ID: <87855.patch.9feb4b26ca66@nixpkgs.nixlore.dev>
In-Reply-To: <87855@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855/commits/9feb4b26ca66ba04ee8325242fdc2b49406b9d6e
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/go.xml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
index ff39276f640e..5e2b711df6e9 100644
--- a/doc/languages-frameworks/go.xml
+++ b/doc/languages-frameworks/go.xml
@@ -75,6 +75,10 @@ pet = buildGoModule rec {
     If you'd like to not have to update this field on dependency changes, 
     run `go mod vendor` in your source repo and set 'vendorSha256 = null;'
   </para>
+
+  <para>
+    <varname>regenGoMod</varname> runs `go mod tidy` before attempting to vendor the package. This is frequently useful when the go.mod file is out of date or incorrect + doesn't match the underlying source code.
+  </para>
  </section>
 
  <section xml:id="ssec-go-legacy">

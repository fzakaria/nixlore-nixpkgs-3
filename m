From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: fix date-dependent tests on 3.2.0
Date: Thu, 17 Dec 2026 19:37:35 +0000
Message-ID: <603899.patch.43d1e35079d8@nixpkgs.nixlore.dev>
In-Reply-To: <603899@nixpkgs.nixlore.dev>
References: <603899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603899/commits/43d1e35079d8d118602c9f39534ef88402c33a26
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6
Not-cherry-picked-because: master has Aurral 3.4.0, which already includes the upstream fix; release-26.11 needs a patch for 3.2.0.
---
 .../au/aurral/fix-listening-mixes-test.patch  | 30 +++++++++++++++++++
 pkgs/by-name/au/aurral/package.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/au/aurral/fix-listening-mixes-test.patch

diff --git a/pkgs/by-name/au/aurral/fix-listening-mixes-test.patch b/pkgs/by-name/au/aurral/fix-listening-mixes-test.patch
new file mode 100644
index 000000000000..35d30271f16b
--- /dev/null
+++ b/pkgs/by-name/au/aurral/fix-listening-mixes-test.patch
@@ -0,0 +1,30 @@
+From 068c414c73f2d1b842d985d982898d588060b985 Mon Sep 17 00:00:00 2001
+From: Lee <hello@leekelly.org>
+Date: Wed, 2 Dec 2026 16:28:22 -0500
+Subject: [PATCH] test(mixes): pin the clock before looking up the radio cover
+
+Upstream-commit: https://github.com/lklynet/aurral/commit/37b359b228daa762494390907ce25a25ad35cbd7
+---
+ .tests/discovery/mixes.test.ts | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/.tests/discovery/mixes.test.ts b/.tests/discovery/mixes.test.ts
+index 23ece63..731be3d 100644
+--- a/.tests/discovery/mixes.test.ts
++++ b/.tests/discovery/mixes.test.ts
+@@ -121,6 +121,7 @@ test("listening mixes rank Library tracks by when and how often they were played
+     ["Boards Radio"],
+   );
+
++  vi.spyOn(Date, "now").mockReturnValue(NOW);
+   const radio = mixes.find((mix) => mix.id.startsWith("radio-"))!;
+   const cover = await browse.getBrowseCover(testUser(userId), "mix", radio.id);
+   assert.deepEqual(cover, {
+@@ -135,7 +136,6 @@ test("listening mixes rank Library tracks by when and how often they were played
+   assert.equal(drawn, reused);
+   assert.ok((await fs.stat(drawn)).size > 0);
+
+-  vi.spyOn(Date, "now").mockReturnValue(NOW);
+   const enqueue = vi.spyOn(operations.playlistOperationQueue, "enqueuePayload");
+   await browse.saveBrowsePlaylist(testUser(userId), "mix", "on-repeat");
+   assert.partialDeepStrictEqual(enqueue.mock.calls[0]?.[0], {
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index e152fbbf65e3..d776914ecfab 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-F8Ua3NhkTB/4wkDq56R9nvGYRG4nKlldDfor9Gxf43w=";
   };
 
+  patches = [ ./fix-listening-mixes-test.patch ];
+
   postPatch = relaxNodeVersion;
 
   pnpmDeps = fetchPnpmDeps {

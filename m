From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-buildtools: enable structuredAttrs
Date: Fri, 18 Dec 2026 14:33:04 +0000
Message-ID: <604231.patch.953938eefe58@nixpkgs.nixlore.dev>
In-Reply-To: <604231@nixpkgs.nixlore.dev>
References: <604231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604231/commits/953938eefe58a646edf394584abbdfdd6bda09a6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel-buildtools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/bazel-buildtools/package.nix b/pkgs/by-name/ba/bazel-buildtools/package.nix
index a1467ff748ff..92fc512e67e0 100644
--- a/pkgs/by-name/ba/bazel-buildtools/package.nix
+++ b/pkgs/by-name/ba/bazel-buildtools/package.nix
@@ -34,6 +34,8 @@ buildGoModule (finalAttrs: {
     "-X main.buildScmRevision=${finalAttrs.src.rev}"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tools for working with Google's bazel buildtool. Includes buildifier, buildozer, and unused_deps";
     homepage = "https://github.com/bazel-contrib/buildtools";

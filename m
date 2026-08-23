From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] buildEnv: enable strictDeps
Date: Sun, 23 Aug 2026 12:55:28 +0000
Message-ID: <555734.patch.4f952e052f72@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734/commits/4f952e052f72f5572650bc0838de1cd5c7aa62fb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260823125528.Pjw9ZJdj88ZYyTMrCwJj--6-5o_7aC7YCFPNgp344Js@z>

---
 pkgs/build-support/buildenv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 797126aa7644..4281e713613e 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -97,6 +97,8 @@ lib.makeOverridable (
         # Explicitly opt in: builder.pl reads all configuration from file $ENV["NIX_ATTRS_JSON_FILE"].
         __structuredAttrs = true;
 
+        strictDeps = true;
+
         inherit
           extraOutputsToInstall
           manifest

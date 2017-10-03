From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchpatch: allow callers to specify postFetch sensibly
Date: Tue, 03 Oct 2017 16:50:52 +0000
Message-ID: <30063.patch.dd8a42a224e2@nixpkgs.nixlore.dev>
In-Reply-To: <30063@nixpkgs.nixlore.dev>
References: <30063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30063/commits/dd8a42a224e244a6de5267259f156f7e6ee090ad
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this fix, it seemed to be trying to merge our postFetch with the
patch normalization logic, but accidentally clobbering the whole thing
with the passed-in value.
---
 pkgs/build-support/fetchpatch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index a9bfac320fb8..e3159d205301 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -27,4 +27,4 @@ fetchurl ({
       "$tmpfile" > "$out"
     ${args.postFetch or ""}
   '';
-} // builtins.removeAttrs args ["stripLen" "addPrefixes" "excludes"])
+} // builtins.removeAttrs args ["stripLen" "addPrefixes" "excludes" "postFetch"])

From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/systems/inspect: Fix after assertions
Date: Fri, 11 May 2018 23:11:14 +0000
Message-ID: <40387.patch.f4de66977749@nixpkgs.nixlore.dev>
In-Reply-To: <40387@nixpkgs.nixlore.dev>
References: <40387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40387/commits/f4de66977749f733b9a13d5f03550960ff800b0b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Function are never equal in Nix, so we need to filter out this attribute
in ABIs.
---
 lib/systems/inspect.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 9960954e4649..c0c283469fe9 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -3,6 +3,9 @@ with import ./parse.nix { inherit lib; };
 with lib.attrsets;
 with lib.lists;
 
+let abis_ = abis; in
+let abis = lib.mapAttrs (_: abi: builtins.removeAttrs abi [ "assertions" ]) abis_; in
+
 rec {
   patterns = rec {
     isi686         = { cpu = cpuTypes.i686; };

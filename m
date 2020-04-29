From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/elk.nix: fix issue in the elasticsearch-curator
Date: Wed, 29 Apr 2020 13:28:17 +0000
Message-ID: <86321.patch.dcb01353b304@nixpkgs.nixlore.dev>
In-Reply-To: <86321@nixpkgs.nixlore.dev>
References: <86321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86321/commits/dcb01353b3041e067958f3bdde85635730475ee3
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The elasticsearch-curator was not deleting indices because the indices
had ILM policies associated with them. This is now fixed by
configuring the elasticsearch-curator with `allow_ilm_indices: true`.

Also see: https://github.com/elastic/curator/issues/1490
---
 nixos/tests/elk.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index d3dc6dde1359..7e87197ed9f3 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -101,6 +101,7 @@ let
                       prefixed indices. Ignore the error if the filter does not result in an
                       actionable list of indices (ignore_empty_list) and exit cleanly.
                     options:
+                      allow_ilm_indices: true
                       ignore_empty_list: True
                       disable_action: False
                     filters:

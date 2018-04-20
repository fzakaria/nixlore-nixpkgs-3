From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] nixos/prometheus: Correct documentation for external_labels
Date: Fri, 20 Apr 2018 11:51:13 +0000
Message-ID: <39230.patch.b2af4e9c72a5@nixpkgs.nixlore.dev>
In-Reply-To: <39230@nixpkgs.nixlore.dev>
References: <39230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39230/commits/b2af4e9c72a5e7b8cd0b19d413500e67a39c1d59
X-GitHub-Login: joehealy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As description is literal XML, I need to escape < and > by hand.
---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 85f39c2a43b5..80122e69d167 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -126,7 +126,7 @@ let
 
           If honor_labels is set to "false", label conflicts are
           resolved by renaming conflicting labels in the scraped data
-          to "exported_<original-label>" (for example
+          to "exported_&lt;original-label&gt;" (for example
           "exported_instance", "exported_job") and then attaching
           server-side labels. This is useful for use cases such as
           federation, where all labels specified in the target should

From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac: add patches for 18 CVEs
Date: Mon, 21 Dec 2026 11:01:03 +0000
Message-ID: <605439.patch.46a31cc16d46@nixpkgs.nixlore.dev>
In-Reply-To: <605439@nixpkgs.nixlore.dev>
References: <605439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605439/commits/46a31cc16d469d87ffdae23905bb58c6300b2d3f
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the upstream fixes for CVE-2026-136191, CVE-2026-136193,
CVE-2026-136194, CVE-2026-136196, CVE-2026-140036, CVE-2026-140037,
CVE-2026-140121, CVE-2026-142781, CVE-2026-145483, CVE-2026-145484,
CVE-2026-145485, CVE-2026-145486, CVE-2026-145487, CVE-2026-145488,
CVE-2026-151975, CVE-2026-151976, CVE-2026-152918 and CVE-2026-152919
to 26.07.0.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/gp/gpac/CVE-2026-145487.patch | 38 +++++++++
 pkgs/by-name/gp/gpac/package.nix           | 97 ++++++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpac/CVE-2026-145487.patch

diff --git a/pkgs/by-name/gp/gpac/CVE-2026-145487.patch b/pkgs/by-name/gp/gpac/CVE-2026-145487.patch
new file mode 100644
index 000000000000..971eb5797327
--- /dev/null
+++ b/pkgs/by-name/gp/gpac/CVE-2026-145487.patch
@@ -0,0 +1,38 @@
+Rebased onto 26.07.0 from https://github.com/gpac/gpac/commit/fb67716eaf9e013e5180acbaa1c9801893cbe13b
+
+diff --git a/src/scene_manager/loader_xmt.c b/src/scene_manager/loader_xmt.c
+index bdae679ca..35ea32f86 100644
+--- a/src/scene_manager/loader_xmt.c
++++ b/src/scene_manager/loader_xmt.c
+@@ -3192,6 +3192,7 @@ attach_node:
+ 					}
+ 				default:
+ 					xmt_report(parser, GF_OK, "Warning: node %s defined outside scene scope - skipping", name);
++					gf_list_del_item(parser->peeked_nodes, node);
+ 					gf_node_register(node, NULL);
+ 					gf_node_unregister(node, NULL);
+ 					break;
+@@ -3207,6 +3208,7 @@ attach_node:
+ 					M_Group *gr = (M_Group *)gf_sg_get_root_node(parser->load->scene_graph);
+ 					if (!gr) {
+ 						xmt_report(parser, GF_OK, "Warning: node %s defined outside scene scope - skipping", name);
++						gf_list_del_item(parser->peeked_nodes, node);
+ 						gf_node_register(node, NULL);
+ 						gf_node_unregister(node, NULL);
+ 					} else {
+@@ -3221,6 +3223,7 @@ attach_node:
+ 				gf_node_register(node, NULL);
+ 			} else {
+ 				xmt_report(parser, GF_OK, "Warning: node %s defined outside scene scope - skipping", name);
++				gf_list_del_item(parser->peeked_nodes, node);
+ 				gf_node_register(node, NULL);
+ 				gf_node_unregister(node, NULL);
+ 			}
+@@ -3276,6 +3279,7 @@ attach_node:
+ 			gf_node_register(node, NULL);
+ 			if (node->sgprivate->num_instances == 1)
+ 				xmt_remove_od_links_for_node(parser, node);
++			gf_list_del_item(parser->peeked_nodes, node);
+ 			gf_node_unregister(node, NULL);
+ 			node_processed = GF_TRUE;
+ 		}
diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 56b580dd6fd2..e488c6685a26 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -79,6 +79,103 @@ let
         url = "https://github.com/gpac/gpac/commit/83585cafbb1292b075e3f59dcb4083706d724f35.patch?full_index=1";
         hash = "sha256-osvBvF+DzRqx3mT32EXyVSd+mKS2pdszAeN9QcajtcQ=";
       })
+      (fetchpatch2 {
+        name = "CVE-2026-136191.patch";
+        url = "https://github.com/gpac/gpac/commit/0c2e074ed0126a2c4f1858f9556606a29cc7b566.patch?full_index=1";
+        hash = "sha256-cfoJRoP3tV6DI5xPfEaS+be6QhqjfpDELJH/5KBKSCU=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-136193.patch";
+        url = "https://github.com/gpac/gpac/commit/a86b27d198b91e61f5281f31875fb07b31595922.patch?full_index=1";
+        hash = "sha256-khNqb9cbniABQJDnlsSrPg1hiXYZU8tsPmUH+bsZcLY=";
+        # the unit tests do not exist in 26.07.0
+        excludes = [ "src/ietf/unittests/*" ];
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-136194.patch";
+        url = "https://github.com/gpac/gpac/commit/a0d5502f3db890e48c6c10cc938438ad49ff4c5b.patch?full_index=1";
+        hash = "sha256-5qB5fYBj/j5N5lMhr/DNNmY8l3DveEbrZqvS10S0Q7E=";
+        # the unit tests do not exist in 26.07.0
+        excludes = [ "src/ietf/unittests/*" ];
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-136196.patch";
+        url = "https://github.com/gpac/gpac/commit/0a15655748f8883f50d9a5ed8a338ffea07bef20.patch?full_index=1";
+        hash = "sha256-LN9XHrgL0owlZhykFvKFlZXKFLl6IsgD6eswEoytA1Y=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-140036.patch";
+        url = "https://github.com/gpac/gpac/commit/d390ac23a853ef68076ac60dc654597eb3feb131.patch?full_index=1";
+        hash = "sha256-XvMgjQbbiT97cClMTnZlrOQg3eCRA3VPP8g4qcRAWiM=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-140037.patch";
+        url = "https://github.com/gpac/gpac/commit/496ac94c5f06a3d05e0d05c0fa6876b47530484a.patch?full_index=1";
+        hash = "sha256-V1UAF5rOy5c6nF+VJT4mNUHHkhvna2sHMEcY1tZxDdc=";
+        # the unit tests do not exist in 26.07.0
+        excludes = [ "src/ietf/unittests/*" ];
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-140121.patch";
+        url = "https://github.com/gpac/gpac/commit/6c0f0718e62832c6df3207f8ecdf465dd62ae69f.patch?full_index=1";
+        hash = "sha256-mupZXsed8HXZdLUpgM9uIP3nrIZ5e6iQI5WnA8LjHMY=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-142781.patch";
+        url = "https://github.com/gpac/gpac/commit/7333a95566a0a7829df0ec130e16173d4fb92fec.patch?full_index=1";
+        hash = "sha256-/2jdXWOFLDBOV8Vu8LfdA4TM6Ria3S9ka3iYUPDqmOg=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-145483.patch";
+        url = "https://github.com/gpac/gpac/commit/141167d2d9f71b51e059014bdfc6b96416e1476f.patch?full_index=1";
+        hash = "sha256-KWReOOotycijv4IpY22YXxO0O9Qf2R/z31B9ND9qtiw=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-145484.patch";
+        url = "https://github.com/gpac/gpac/commit/28439dbfe389daac9be2d4280fc06d1a76667136.patch?full_index=1";
+        hash = "sha256-Qra6kVBmIoagiLdc7lwsrD6WMFrrMgbKCKiCIvM5YYU=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-145485.patch";
+        url = "https://github.com/gpac/gpac/commit/bdfe7c2ad1a4d57cbce17302249f0a1320f2ed9f.patch?full_index=1";
+        hash = "sha256-RUcuvm3JFD88NCmwTgr+GwwhVccLMgt+Cv6lLTdr9BQ=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-145486.patch";
+        url = "https://github.com/gpac/gpac/commit/94fa5dca3aefe34d0bfd42422eef823b9531bd28.patch?full_index=1";
+        hash = "sha256-4uPlwTF1JUMoIACWYImTqb/OtIUMDQMqF7PwJfN+mI0=";
+      })
+      ./CVE-2026-145487.patch
+      (fetchpatch2 {
+        name = "CVE-2026-145488.patch";
+        url = "https://github.com/gpac/gpac/commit/c14f82f862bbbdd98e3a3d6fd3a7df2f611fd30f.patch?full_index=1";
+        hash = "sha256-aeEgbgE1cU2HzkdX+djQpbKZcjcetDcxUIgIQpnDz84=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-151975.patch";
+        url = "https://github.com/gpac/gpac/commit/e2a3ecb7b3c0d58a074915e735f40b91ae196c81.patch?full_index=1";
+        hash = "sha256-LLAXcKZuiSHvzSitDYth9bAFjUO6stb2nhx1/fOgFFs=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-151976.patch";
+        url = "https://github.com/gpac/gpac/commit/84ed88f01bebb7acaa8ea9c9dc46f1d4c4dae12e.patch?full_index=1";
+        hash = "sha256-GA0FVb7r7AIUKD1kJVeFYEhdtodBh5TYEOEQmM4ROcY=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-152918.patch";
+        url = "https://github.com/gpac/gpac/commit/84273878a1efa8fb5b26119b9bad6c768e075a01.patch?full_index=1";
+        hash = "sha256-X8U9A6OLg5urfX8lkDGPICJ4PUYZd5QqpNqTLlW3QAw=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-152918-2.patch";
+        url = "https://github.com/gpac/gpac/commit/91bc121c0c6b1eae7a716b3467db0ad000803e78.patch?full_index=1";
+        hash = "sha256-aYxqGBGX6afB/IJQhTw3os68A5zbD42Ym9p8poLn5Gk=";
+      })
+      (fetchpatch2 {
+        name = "CVE-2026-152919.patch";
+        url = "https://github.com/gpac/gpac/commit/d61668af61986652ec1951ac9a31c66075efbf77.patch?full_index=1";
+        hash = "sha256-SjcpGHPYJ1lIXFCxcHgf2IqmjiBkSVIzE6LVdy72uD4=";
+      })
     ];
     updateScript = gitUpdater {
       rev-prefix = "v";

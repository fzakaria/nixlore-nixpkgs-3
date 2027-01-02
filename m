From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnv: break equal-priority symlink ties deterministically
Date: Sat, 02 Jan 2027 04:39:23 +0000
Message-ID: <610434.patch.297604253143@nixpkgs.nixlore.dev>
In-Reply-To: <610434@nixpkgs.nixlore.dev>
References: <610434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610434/commits/2976042531438c8b98156f373c0a51c1106d6189
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 .../build-fhsenv-bubblewrap/rootfs-builder/src/main.rs      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
index ab11ba807350..ddbb9b138f36 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
@@ -245,10 +245,10 @@ fn build_plan(
     let mut final_plan: HashMap<PathBuf, PathBuf> = HashMap::new();
     for (path, candidates) in all_candidates {
         let best = candidates
-            .into_iter()
-            .min_by_key(|&CandidatePath { priority, .. }| priority)
+            .iter()
+            .min_by_key(|c| (c.priority, &c.root, &c.relative))
             .ok_or(anyhow!("candidate list empty"))?;
-        final_plan.insert(path, best.root.join(best.relative));
+        final_plan.insert(path, best.root.join(&best.relative));
     }
 
     Ok(final_plan)

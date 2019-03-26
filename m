From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/gitlab: added gzip and bzip2 as dependencies for gitaly
Date: Tue, 26 Mar 2019 22:20:00 +0000
Message-ID: <58413.patch.5831439bf183@nixpkgs.nixlore.dev>
In-Reply-To: <58413@nixpkgs.nixlore.dev>
References: <58413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58413/commits/5831439bf183eb549a0c52dc5827378f62fa8885
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 292c1ce7ffbade7442eb040c344c088ff57db9f8)
---
 nixos/modules/services/misc/gitlab.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index b8617e48d8e0..baa1c855c116 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -515,6 +515,8 @@ in {
         gitAndTools.git
         cfg.packages.gitaly.rubyEnv
         cfg.packages.gitaly.rubyEnv.wrappedRuby
+        gzip
+        bzip2
       ];
       serviceConfig = {
         Type = "simple";

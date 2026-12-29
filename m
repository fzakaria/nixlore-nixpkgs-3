From: "jys1670" <jys1670@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.sing-box: drop ineffective nginx allow/deny
Date: Tue, 29 Dec 2026 06:14:05 +0000
Message-ID: <608821.patch.a1377b09142d@nixpkgs.nixlore.dev>
In-Reply-To: <608821@nixpkgs.nixlore.dev>
References: <608821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608821/commits/a1377b09142da847719342777679bd4ac9aaa5f3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (claude-opus-5-6)
(cherry picked from commit 95bad8f8e8c4a7d94824f1d22b8f370fd1fa730f)
---
 nixos/tests/sing-box.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
index 13944ab5c696..46a95dc9264a 100644
--- a/nixos/tests/sing-box.nix
+++ b/nixos/tests/sing-box.nix
@@ -158,8 +158,6 @@ in
               extraConfig = ''
                 default_type text/plain;
                 return 200 "$server_protocol $remote_addr";
-                allow ${hosts."${server_host}"}/32;
-                deny all;
               '';
             };
           };

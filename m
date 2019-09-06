From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] Fix missing "using ThrownError"
Date: Fri, 06 Sep 2019 09:14:01 +0000
Message-ID: <68193.patch.6b405f978979@nixpkgs.nixlore.dev>
In-Reply-To: <68193@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193/commits/6b405f9789797cd5a3a5d13a69dc6ef1164b3a15
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-option/nixos-option.cc | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
index 1fde8986fdf5..383755f884a1 100644
--- a/nixos/modules/installer/tools/nixos-option/nixos-option.cc
+++ b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
@@ -37,6 +37,7 @@ using nix::PathSet;
 using nix::Strings;
 using nix::Symbol;
 using nix::tAttrs;
+using nix::ThrownError;
 using nix::tLambda;
 using nix::tString;
 using nix::UsageError;

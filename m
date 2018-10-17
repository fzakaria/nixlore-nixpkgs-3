From: "Colin Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: Turn on TCP_CONG_ADVANCED which allows TCP BBR to be a module.
Date: Wed, 17 Oct 2018 04:16:06 +0000
Message-ID: <48604.patch.f032510226e1@nixpkgs.nixlore.dev>
In-Reply-To: <48604@nixpkgs.nixlore.dev>
References: <48604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48604/commits/f032510226e18e0ed19ab8dfb42da0b9e3343cb3
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like TCP_CONG_ADVANCED gates the TCP BBR module.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 27a615d7bb96..09897e7667e2 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -116,6 +116,7 @@ let
       CLS_U32_MARK       = yes;
       BPF_JIT            = when (stdenv.hostPlatform.system == "x86_64-linux") yes;
       WAN                = yes;
+      TCP_CONG_ADVANCED  = yes;
       # Required by systemd per-cgroup firewalling
       CGROUP_BPF                  = option yes;
       CGROUP_NET_PRIO             = yes; # Required by systemd

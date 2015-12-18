From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] build-fhs-chrootenv: add /etc/mtab -> /proc/mounts symlink
Date: Fri, 18 Dec 2015 08:22:00 +0000
Message-ID: <11804.patch.2e089e6b7c29@nixpkgs.nixlore.dev>
In-Reply-To: <11804@nixpkgs.nixlore.dev>
References: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804/commits/2e089e6b7c29ffe51357c937c60238566f38ffa9
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to be able to run some programs (e.g. tune2fs) in the chroot.

AFAIK, /etc/mtab is deprecated, but programs still use it.

(cherry picked from commit ad49db64da904bf408a9f5b54764c8649f54629a)
---
 pkgs/build-support/build-fhs-chrootenv/env.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/build-fhs-chrootenv/env.nix b/pkgs/build-support/build-fhs-chrootenv/env.nix
index a245778bf386..4c307a77d126 100644
--- a/pkgs/build-support/build-fhs-chrootenv/env.nix
+++ b/pkgs/build-support/build-fhs-chrootenv/env.nix
@@ -98,6 +98,9 @@ let
       # symlink SSL certs
       mkdir -p ssl
       ln -s /host-etc/ssl/certs ssl/certs
+
+      # symlink /etc/mtab -> /proc/mounts (compat for old userspace progs)
+      ln -s /proc/mounts mtab
     '';
   };
 

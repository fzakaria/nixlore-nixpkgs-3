From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-fhs-chrootenv: add /etc/os-release from host
Date: Sat, 03 Oct 2015 12:46:06 +0000
Message-ID: <10205.patch.05668fbe92d8@nixpkgs.nixlore.dev>
In-Reply-To: <10205@nixpkgs.nixlore.dev>
References: <10205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10205/commits/05668fbe92d805f311be54931d576ec1b0382def
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows software inside the chroot to identify the host OS via the
standard /etc/os-release file.
---
 pkgs/build-support/build-fhs-chrootenv/env.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhs-chrootenv/env.nix b/pkgs/build-support/build-fhs-chrootenv/env.nix
index a2ac8288e8ec..9665c71d3dfd 100644
--- a/pkgs/build-support/build-fhs-chrootenv/env.nix
+++ b/pkgs/build-support/build-fhs-chrootenv/env.nix
@@ -95,6 +95,7 @@ let
       # symlink other core stuff
       ln -s /host-etc/localtime localtime
       ln -s /host-etc/machine-id machine-id
+      ln -s /host-etc/os-release os-release
 
       # symlink PAM stuff
       ln -s /host-etc/pam.d pam.d

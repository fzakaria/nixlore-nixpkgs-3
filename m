From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: setup self-referential symlink
Date: Sun, 29 Apr 2018 20:08:07 +0000
Message-ID: <39682.patch.b7858be293b9@nixpkgs.nixlore.dev>
In-Reply-To: <39682@nixpkgs.nixlore.dev>
References: <39682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39682/commits/b7858be293b91729103b778f7be627c70632121d
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to, for example, use fork of nixpkgs as a nix-channel:

$ sudo nix-channel --add https://github.com/serokell/nixpkgs nixos
$ sudo nix-channel --update
$ sudo nixos-rebuild switch

Currently this results in the following error:

warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
---
 nixpkgs | 1 +
 1 file changed, 1 insertion(+)
 create mode 120000 nixpkgs

diff --git a/nixpkgs b/nixpkgs
new file mode 120000
index 000000000000..945c9b46d684
--- /dev/null
+++ b/nixpkgs
@@ -0,0 +1 @@
+.
\ No newline at end of file

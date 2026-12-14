From: "justpranavrs" <185223721+justpranavrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs(tmpfsSize): misleading documentation for type integer in boot.tmp.tmpfsSize
Date: Mon, 14 Dec 2026 17:35:35 +0000
Message-ID: <602404.patch.c38eaf461bc1@nixpkgs.nixlore.dev>
In-Reply-To: <602404@nixpkgs.nixlore.dev>
References: <602404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602404/commits/c38eaf461bc170f5857264ce800d15c350df49f8
X-GitHub-Login: justpranavrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixes the documentation which was misleading when a type integer was
passed for boot.tmp.tmpfsSize
---
 nixos/modules/system/boot/tmp.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index c8286979ff41..7b3a6ae57fdb 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -26,8 +26,14 @@ in
         ];
         default = "50%";
         description = ''
-          Size of tmpfs in percentage.
-          Percentage is defined by systemd.
+          The Maximum limit of allocated space for tmpfs instance.
+          Accepts a suffix of K, M or G for kilo, mega and giga.
+          Also accepts a suffix "%" to limit tmpfs based on the size of RAM.
+          If no unit is specified, the value is treated in the number of bytes.
+
+          ::: {.note}
+          The allocated size is rounded off to a multiple of PAGE_SIZE.
+          :::
         '';
       };
 

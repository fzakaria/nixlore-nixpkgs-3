From: "Tomasz Kontusz" <tomasz.kontusz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix linking to /host-etc/ in build-fhs-userenv
Date: Sun, 01 Mar 2015 12:49:21 +0000
Message-ID: <6614.patch.a1a079a0ea69@nixpkgs.nixlore.dev>
In-Reply-To: <6614@nixpkgs.nixlore.dev>
References: <6614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6614/commits/a1a079a0ea691a5287cfc25dd047fc1db48f9156
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv/chroot-user.rb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-userenv/chroot-user.rb b/pkgs/build-support/build-fhs-userenv/chroot-user.rb
index 857ccd58cd7f..83a2c7db1261 100755
--- a/pkgs/build-support/build-fhs-userenv/chroot-user.rb
+++ b/pkgs/build-support/build-fhs-userenv/chroot-user.rb
@@ -29,7 +29,7 @@ symlinks =
     ['pam.d', 'static'],
     ['fonts/fonts.conf', 'static'],
     ['fonts/conf.d/00-nixos.conf', 'static'],
-  ].map! { |x| [ "host-etc/#{x[1]}/#{x[0]}", "etc/#{File.dirname x[0]}" ] }
+  ].map! { |x| [ "/host-etc/#{x[1]}/#{x[0]}", "etc/#{File.dirname x[0]}" ] }
 
 require 'tmpdir'
 require 'fileutils'

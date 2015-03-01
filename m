From: "Tomasz Kontusz" <tomasz.kontusz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add /etc/machine-id to build-fhs-userenv to make dbus clients work
Date: Sun, 01 Mar 2015 12:49:22 +0000
Message-ID: <6614.patch.5f40f885fa51@nixpkgs.nixlore.dev>
In-Reply-To: <6614@nixpkgs.nixlore.dev>
References: <6614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6614/commits/5f40f885fa518586ffe39305397cfd6171fd5f80
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv/chroot-user.rb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhs-userenv/chroot-user.rb b/pkgs/build-support/build-fhs-userenv/chroot-user.rb
index 83a2c7db1261..75a3820173d9 100755
--- a/pkgs/build-support/build-fhs-userenv/chroot-user.rb
+++ b/pkgs/build-support/build-fhs-userenv/chroot-user.rb
@@ -29,6 +29,7 @@ symlinks =
     ['pam.d', 'static'],
     ['fonts/fonts.conf', 'static'],
     ['fonts/conf.d/00-nixos.conf', 'static'],
+    ['machine-id', ''],
   ].map! { |x| [ "/host-etc/#{x[1]}/#{x[0]}", "etc/#{File.dirname x[0]}" ] }
 
 require 'tmpdir'

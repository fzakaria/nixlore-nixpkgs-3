From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modemmanager: use polkit permissive
Date: Tue, 15 Oct 2019 21:37:00 +0000
Message-ID: <71208.patch.45bd404036df@nixpkgs.nixlore.dev>
In-Reply-To: <71208@nixpkgs.nixlore.dev>
References: <71208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71208/commits/45bd404036df19fb4290641905caf72cf5b4d105
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes MM_DEFAULT_USER_POLICY = "yes" [0] [1]

[0]: https://gitlab.freedesktop.org/mobile-broadband/ModemManager/blob/8a652179deb5d0e496dd084d0a18ac457c833f62/data/org.freedesktop.ModemManager1.policy.in.in#L26
[1]: https://gitlab.freedesktop.org/mobile-broadband/ModemManager/blob/8a652179deb5d0e496dd084d0a18ac457c833f62/configure.ac#L298
---
 pkgs/tools/networking/modem-manager/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
index 221e873387f1..becf8dbbdf78 100644
--- a/pkgs/tools/networking/modem-manager/default.nix
+++ b/pkgs/tools/networking/modem-manager/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
     "--localstatedir=/var"
     "--with-systemd-suspend-resume"
     "--with-systemd-journal"
+    "--with-polkit=permissive"
   ];
 
   preCheck = ''

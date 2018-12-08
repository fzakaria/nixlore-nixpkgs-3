From: "eyjhbb@gmail.com" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] displaylink: changed systemd start to not block
Date: Sat, 08 Dec 2018 23:21:22 +0000
Message-ID: <51760.patch.c72bb28b9cb5@nixpkgs.nixlore.dev>
In-Reply-To: <51760@nixpkgs.nixlore.dev>
References: <51760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51760/commits/c72bb28b9cb5138d39647f8fa12394443fea682d
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously during boot, displaylink would hang during boot for the 2
minutes timeout.
---
 pkgs/os-specific/linux/displaylink/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index af8c790e325f..4bb6a57f65e1 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -44,6 +44,7 @@ in stdenv.mkDerivation rec {
       main systemd "$out/lib/udev/rules.d/99-displaylink.rules" "$out/lib/udev/displaylink.sh"
     )
     sed -i '2iPATH=${systemd}/bin:$PATH' $out/lib/udev/displaylink.sh
+    sed -i 's,systemctl start,systemctl start --no-block,g' $out/lib/udev/displaylink.sh
 
     install -Dt $out/lib/displaylink *.spkg
     install -Dm755 ${bins}/DisplayLinkManager $out/bin/DisplayLinkManager

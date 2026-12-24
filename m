From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] nixos/systemd/userdb: load users from systemd credentials
Date: Thu, 24 Dec 2026 09:06:11 +0000
Message-ID: <606823.patch.84f27a5077ac@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/84f27a5077ac6becc18dba54c02c8ba6945db063
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090611.QaejNk-KxT8hmGAakVDItGTQS7hQeDmVOKIsYPugODs@z>

Enables the systemd-userdb-load-credentials service, which sets up user
accounts based on systemd system credentials.
---
 nixos/modules/system/boot/systemd/userdbd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/userdbd.nix b/nixos/modules/system/boot/systemd/userdbd.nix
index 8f88f0960433..42fa859a6c80 100644
--- a/nixos/modules/system/boot/systemd/userdbd.nix
+++ b/nixos/modules/system/boot/systemd/userdbd.nix
@@ -61,9 +61,11 @@ in
     systemd.additionalUpstreamSystemUnits = [
       "systemd-userdbd.socket"
       "systemd-userdbd.service"
+      "systemd-userdb-load-credentials.service"
     ];
 
     systemd.sockets.systemd-userdbd.wantedBy = [ "sockets.target" ];
+    systemd.services.systemd-userdb-load-credentials.wantedBy = [ "sysinit.target" ];
 
     # OpenSSH requires AuthorizedKeysCommand to be owned only by root.
     # Referencing `userdbctl` directly from the Nix store won't work, as

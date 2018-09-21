From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslogd: fix broken module
Date: Fri, 21 Sep 2018 15:39:51 +0000
Message-ID: <47134.patch.35e799ba46b7@nixpkgs.nixlore.dev>
In-Reply-To: <47134@nixpkgs.nixlore.dev>
References: <47134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47134/commits/35e799ba46b730846994e5f4ae899a010b3841f6
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/rsyslogd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/logging/rsyslogd.nix b/nixos/modules/services/logging/rsyslogd.nix
index 1ea96b8f1325..d41fe975ad01 100644
--- a/nixos/modules/services/logging/rsyslogd.nix
+++ b/nixos/modules/services/logging/rsyslogd.nix
@@ -85,6 +85,8 @@ in
 
     environment.systemPackages = [ pkgs.rsyslog ];
 
+    services.journald.extraConfig = "ForwardToSyslog=yes";
+
     systemd.services.syslog =
       { description = "Syslog Daemon";
 

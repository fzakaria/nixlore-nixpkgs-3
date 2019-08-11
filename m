From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acpid: fix escaping in handlers doc example
Date: Sun, 11 Aug 2019 15:02:17 +0000
Message-ID: <66484.patch.a2b3370d5cc5@nixpkgs.nixlore.dev>
In-Reply-To: <66484@nixpkgs.nixlore.dev>
References: <66484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66484/commits/a2b3370d5cc5f54470c942dd283464f791d54bb3
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/acpid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index 4c97485d9726..22ada2225b44 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -88,7 +88,7 @@ in
             event = "ac_adapter/*";
             action = ''
               vals=($1)  # space separated string to array of multiple values
-              case ''${vals[3]} in
+              case \'\'$\{vals[3]} in
                   00000000)
                       echo unplugged >> /tmp/acpi.log
                       ;;

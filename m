From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/iio: explain why you might want IIO sensor support.
Date: Sun, 15 Mar 2020 03:03:56 +0000
Message-ID: <82629.patch.b5c7885cae29@nixpkgs.nixlore.dev>
In-Reply-To: <82629@nixpkgs.nixlore.dev>
References: <82629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82629/commits/b5c7885cae2902fc3484ffd3cca6563384ab7c16
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Anderson <dave@natulte.net>
---
 nixos/modules/hardware/sensor/iio.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/sensor/iio.nix b/nixos/modules/hardware/sensor/iio.nix
index a8bc18800021..86fc196a18a5 100644
--- a/nixos/modules/hardware/sensor/iio.nix
+++ b/nixos/modules/hardware/sensor/iio.nix
@@ -8,7 +8,11 @@ with lib;
   options = {
     hardware.sensor.iio = {
       enable = mkOption {
-        description = "Enable this option to support IIO sensors.";
+        description = ''
+          Enable this option to support IIO sensors.
+
+          IIO sensors are used for orientation and ambient light
+          sensors on some mobile devices.'';
         type = types.bool;
         default = false;
       };

From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] writers.writeFSharp: set a writable DOTNET_CLI_HOME for the runtime wrapper
Date: Tue, 29 Dec 2026 22:37:36 +0000
Message-ID: <609180.patch.b4676c7135b3@nixpkgs.nixlore.dev>
In-Reply-To: <609180@nixpkgs.nixlore.dev>
References: <609180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609180/commits/b4676c7135b3167535b9cea854a79ce510c42ceb
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229223736.ZeihX4oo-I8DK2NtvC8tZQQruIcqawVO5t90xbznENA@z>

---
 pkgs/build-support/writers/scripts.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 441f47120d7f..f915065ce479 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1348,6 +1348,8 @@ rec {
       fsi = writeBash "fsi" ''
         set -euo pipefail
         export HOME=$NIX_BUILD_TOP/.home
+        mkdir -p "$HOME"
+        export DOTNET_CLI_HOME="$HOME"
         export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
         export DOTNET_CLI_TELEMETRY_OPTOUT=1
         export DOTNET_NOLOGO=1

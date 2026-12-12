From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nixos-rebuild: don't check Python metadata
Date: Sat, 12 Dec 2026 15:19:39 +0000
Message-ID: <601400.patch.e4d64271d4a9@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e4d64271d4a9914db46a152b8012c5e404ccc016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151939.SXSwHQ8EyMI7hwF3lKvpSfAcuq4n-THIqghfqAdN_Hc@z>

---
 pkgs/by-name/ni/nixos-rebuild/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild/package.nix b/pkgs/by-name/ni/nixos-rebuild/package.nix
index e19e23095427..c87ef396711d 100644
--- a/pkgs/by-name/ni/nixos-rebuild/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild/package.nix
@@ -103,6 +103,9 @@ python3Packages.buildPythonApplication rec {
       };
     };
 
+  # complains about version which we really don't care about
+  dontCheckPythonMetadata = true;
+
   meta = {
     description = "Rebuild your NixOS configuration and switch to it, on local hosts and remote";
     homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nixos-rebuild";

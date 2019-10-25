From: "Ersin Akinci" <me@ersinakinci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove unnecessary stdenv dependency
Date: Fri, 25 Oct 2019 08:51:37 +0000
Message-ID: <71972.patch.2a8da84aba8d@nixpkgs.nixlore.dev>
In-Reply-To: <71972@nixpkgs.nixlore.dev>
References: <71972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71972/commits/2a8da84aba8d9f7872629300a7e2a775c0b6e6b0
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 343a187e96a9..6bc326f5b5bd 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -216,7 +216,6 @@ self: super: {
   LeaderF = super.LeaderF.overrideAttrs(old: {
     buildInputs = [
       python3
-      stdenv
     ];
     buildPhase = ''
       patchShebangs .

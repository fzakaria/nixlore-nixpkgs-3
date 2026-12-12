From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] nodejs: mark broken on i686-linux
Date: Sat, 12 Dec 2026 15:19:31 +0000
Message-ID: <601400.patch.a2377ce42368@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a2377ce42368598858cec982ca17e82d805e1898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151931.PHiGxR9uULO6JuX8iffEcIVUP7mxFR9imPq-oEjiPq8@z>

---
 pkgs/development/web/nodejs/nodejs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 3f61ac971d3e..c5a23961f64f 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -658,6 +658,8 @@ let
             lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.freebsd
           ) lib.platforms.littleEndian)
           ++ [ "s390x-linux" ];
+        # Breaks constantly, should probably not be used
+        badPlatforms = [ "i686-linux" ];
         # This broken condition is likely too conservative. Feel free to loosen it if it works.
         broken =
           !canExecute && !canEmulate && (stdenv.buildPlatform.parsed.cpu != stdenv.hostPlatform.parsed.cpu);

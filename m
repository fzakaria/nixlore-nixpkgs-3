From: "Ivan Jager" <aij+git@mrph.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Comment on kDonateLevel
Date: Tue, 10 Apr 2018 04:04:08 +0000
Message-ID: <38669.patch.340270cb4430@nixpkgs.nixlore.dev>
In-Reply-To: <38669@nixpkgs.nixlore.dev>
References: <38669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38669/commits/340270cb4430484029a0833ae3a472c2c2a5fcd6
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig-proxy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/xmrig-proxy/default.nix b/pkgs/applications/misc/xmrig-proxy/default.nix
index 04bc239ea5b2..248f629f2e91 100644
--- a/pkgs/applications/misc/xmrig-proxy/default.nix
+++ b/pkgs/applications/misc/xmrig-proxy/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ libuv libmicrohttpd libuuid ];
 
+  # Set default donation level to 0%. Can be increased at runtime via --donate-level option.
   postPatch = ''
     substituteInPlace src/donate.h --replace "kDonateLevel = 2;" "kDonateLevel = ${toString donateLevel};"
   '';

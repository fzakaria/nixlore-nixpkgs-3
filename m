From: "Sergey Lukjanov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] iperf3: fix compilation to support authentication creds
Date: Thu, 13 Feb 2020 11:16:50 +0000
Message-ID: <80007.patch.692a8cabbcc5@nixpkgs.nixlore.dev>
In-Reply-To: <80007@nixpkgs.nixlore.dev>
References: <80007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80007/commits/692a8cabbcc540b75c6275e4458fee6aaa20b1e6
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Service iperf3 defines authorizedUsersFile and rsaPrivateKey to
enable authenticated iperf server. It requires iperf to be compiled
with openssl.

https://nixos.org/nixos/options.html#services.iperf3.authorizedusersfile
(cherry picked from commit eabc138cb95e866a9676be6c2027e484bf1f7d44)
---
 pkgs/tools/networking/iperf/3.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
index 3427db63f0a5..c6839a3daa1f 100644
--- a/pkgs/tools/networking/iperf/3.nix
+++ b/pkgs/tools/networking/iperf/3.nix
@@ -9,6 +9,9 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ openssl ];
+  configureFlags = [
+    "--with-openssl=${openssl.dev}"
+  ];
 
   outputs = [ "out" "man" ];
 

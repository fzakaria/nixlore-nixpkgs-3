From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] add the two container tests scenarios to the release
Date: Sun, 31 Jan 2016 21:26:46 +0000
Message-ID: <12736.patch.85affc8693a3@nixpkgs.nixlore.dev>
In-Reply-To: <12736@nixpkgs.nixlore.dev>
References: <12736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12736/commits/85affc8693a3d9dd61dc42cf6b8a7c72cb2ab9d8
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index 40a2879e3962..ba1871abdaa9 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -219,6 +219,8 @@ in rec {
   tests.chromium = callTest tests/chromium.nix {};
   tests.cjdns = callTest tests/cjdns.nix {};
   tests.containers = callTest tests/containers.nix {};
+  tests.containers-ipv6 = callTest tests/containers-ipv6.nix {};
+  tests.containers-bridge = callTest tests/containers-bridge.nix {};
   tests.docker = hydraJob (import tests/docker.nix { system = "x86_64-linux"; });
   tests.dockerRegistry = hydraJob (import tests/docker-registry.nix { system = "x86_64-linux"; });
   tests.etcd = hydraJob (import tests/etcd.nix { system = "x86_64-linux"; });

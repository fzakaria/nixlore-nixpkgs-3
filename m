From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containers: add tests for hosts and macvlans
Date: Mon, 12 Dec 2016 13:26:52 +0000
Message-ID: <21096.patch.aa1364affd8f@nixpkgs.nixlore.dev>
In-Reply-To: <21096@nixpkgs.nixlore.dev>
References: <21096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21096/commits/aa1364affd8ff61dd5b3c10b012fb1298de18cdb
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index 4fd48bc2477f..683e09f431f1 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -229,6 +229,8 @@ in rec {
   tests.containers-extra_veth = callTest tests/containers-extra_veth.nix {};
   tests.containers-physical_interfaces = callTest tests/containers-physical_interfaces.nix {};
   tests.containers-tmpfs = callTest tests/containers-tmpfs.nix {};
+  tests.containers-hosts = callTest tests/containers-hosts.nix {};
+  tests.containers-macvlans = callTest tests/containers-macvlans.nix {};
   tests.docker = hydraJob (import tests/docker.nix { system = "x86_64-linux"; });
   tests.dnscrypt-proxy = callTest tests/dnscrypt-proxy.nix { system = "x86_64-linux"; };
   tests.ecryptfs = callTest tests/ecryptfs.nix {};

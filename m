From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/tests/rancher: wait until cross-node pings in multi-node test succeed
Date: Mon, 28 Dec 2026 17:10:11 +0000
Message-ID: <608586.patch.8c94140e14e2@nixpkgs.nixlore.dev>
In-Reply-To: <608586@nixpkgs.nixlore.dev>
References: <608586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608586/commits/8c94140e14e25dd9192b522d09760d81d547cd1a
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228171011.FvMzuhLr7nnNZDOrtzNFYPHYM8Ho67ddFW2kTgHx43o@z>

The test fails sporadically when the daemonset is ready, but the routes
have not been propagated yet. Adding a minimal timout avoids failing the
test before routes have been propagated.

(cherry picked from commit 16795cb1e73890955f82eaad1e3f6569defab072)
---
 nixos/tests/rancher/multi-node.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/rancher/multi-node.nix b/nixos/tests/rancher/multi-node.nix
index 35f977e19a22..ad47429903e9 100644
--- a/nixos/tests/rancher/multi-node.nix
+++ b/nixos/tests/rancher/multi-node.nix
@@ -238,12 +238,12 @@ in
 
       # Verify each server can ping each pod ip
       for pod_ip in pod_ips:
-          server.succeed(f"ping -c 1 {pod_ip}")
-          server2.succeed(f"ping -c 1 {pod_ip}")
-          agent.succeed(f"ping -c 1 {pod_ip}")
+          server.wait_until_succeeds(f"ping -c 1 {pod_ip}", timeout=10)
+          server2.wait_until_succeeds(f"ping -c 1 {pod_ip}", timeout=10)
+          agent.wait_until_succeeds(f"ping -c 1 {pod_ip}", timeout=10)
           # Verify the pods can talk to each other
           for pod in pods:
-              resp = server.succeed(f"kubectl exec {pod} -- socat TCP:{pod_ip}:8000 -")
+              resp = server.wait_until_succeeds(f"kubectl exec {pod} -- socat TCP:{pod_ip}:8000 -", timeout=10)
               t.assertEqual(resp.strip(), "server")
     '';
 

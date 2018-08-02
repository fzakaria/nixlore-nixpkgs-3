From: "Youfu Zhang" <1315097+zhangyoufu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add comment for issue #28620
Date: Thu, 02 Aug 2018 10:12:07 +0000
Message-ID: <44347.patch.ae65ddc8de52@nixpkgs.nixlore.dev>
In-Reply-To: <44347@nixpkgs.nixlore.dev>
References: <44347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44347/commits/ae65ddc8de520a0ddf38171cd7b287018ed6c58a
X-GitHub-Login: zhangyoufu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index be4251667584..d5bbd6dadab4 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -473,6 +473,9 @@ let
               # Remove Dead Interfaces
               ip link show "${n}" >/dev/null 2>&1 && ip link delete "${n}"
               ip link add link "${v.interface}" name "${n}" type vlan id "${toString v.id}"
+              # Try to bring up vlan interface
+              # Note: When master interface is down, we cannot bring vlan interfaces up (#28620)
+              #       Vlan interfaces will be automatically bring up when master is up
               ip link set "${n}" up || true
             '';
             postStop = ''

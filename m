From: "duck" <me@duck.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] docker-containers: Improve devices option examples
Date: Sun, 16 Jun 2019 20:32:50 +0000
Message-ID: <63241.patch.4e64f359700e@nixpkgs.nixlore.dev>
In-Reply-To: <63241@nixpkgs.nixlore.dev>
References: <63241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63241/commits/4e64f359700ebf55ec0b65c6d6ebd7a224c8fa2a
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker-containers.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
index fe5d4e85702c..53c6e5541e39 100644
--- a/nixos/modules/virtualisation/docker-containers.nix
+++ b/nixos/modules/virtualisation/docker-containers.nix
@@ -38,8 +38,9 @@ let
           '';
           example = literalExample ''
             [
-              "/dev/dvb:/dev/dvb"
+              "/dev/dvb"
               "/dev/dri:/dev/dri:r"
+              "/dev/sdb:/dev/sdb:rw"
             ]
           '';
         };

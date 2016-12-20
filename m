From: "Jakob Gillich" <jakob@gillich.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: disable socket activation by default
Date: Tue, 20 Dec 2016 12:45:26 +0000
Message-ID: <21303.patch.5ec513022f73@nixpkgs.nixlore.dev>
In-Reply-To: <21303@nixpkgs.nixlore.dev>
References: <21303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21303/commits/5ec513022f736ed6b9ba01e66c131ff5b4fabd7a
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes issues for many people, see #11478
---
 nixos/modules/virtualisation/docker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 92fe98f3f9c2..0c8bd9913dd1 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -31,7 +31,7 @@ in
     socketActivation =
       mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description =
           ''
             This option enables docker with socket activation. I.e. docker will

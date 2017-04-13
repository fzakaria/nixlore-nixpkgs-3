From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gce/create-gce.sh: remove legacy hydra option
Date: Thu, 13 Apr 2017 07:15:45 +0000
Message-ID: <24869.patch.c83b091ebe56@nixpkgs.nixlore.dev>
In-Reply-To: <24869@nixpkgs.nixlore.dev>
References: <24869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24869/commits/c83b091ebe56a608a9a98a76c042006583f0baac
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/gce/create-gce.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
index 09c8eaf13beb..ef1801fe54be 100755
--- a/nixos/maintainers/scripts/gce/create-gce.sh
+++ b/nixos/maintainers/scripts/gce/create-gce.sh
@@ -12,7 +12,6 @@ nix-build '<nixpkgs/nixos>' \
    --arg configuration "{ imports = [ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]; }" \
    --argstr system x86_64-linux \
    -o gce \
-   --option extra-binary-caches https://hydra.nixos.org \
    -j 10
 
 img_path=$(echo gce/*.tar.gz)

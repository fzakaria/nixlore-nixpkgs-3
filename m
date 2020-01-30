From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_5_5.nvidia_x11: fix build
Date: Thu, 30 Jan 2020 15:50:45 +0000
Message-ID: <78869.patch.f9b5d93a48c6@nixpkgs.nixlore.dev>
In-Reply-To: <78869@nixpkgs.nixlore.dev>
References: <78869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78869/commits/f9b5d93a48c67b3bb58c40300b6a66db44fd31b6
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index f5aad76b0b49..f9c8406d6092 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -26,6 +26,12 @@ rec {
       sha256_64bit = "057wq9p2vl87gy61f079b6d7clw2vhw3kq7rj411brhrnvr7shmd";
       settingsSha256 = "1hr1n78c92zksnnryrcz4b8kxvi6kz4yp801ks85hq4a3rryj4vg";
       persistencedSha256 = "050znx2scm7x3r7czsz77ddjh4bs18hdd3k3shwpi3zflkmnhnvj";
+      patches =
+        # https://gitlab.com/snippets/1923197
+        lib.optional (lib.versionAtLeast (kernel.version or "0") "5.5") (fetchurl {
+          url = "https://gitlab.com/snippets/1923197/raw";
+          sha256 = "012qdsk0sbip6417172jx2iqw7ck8pc204xlsw9bh33jhng61kbx";
+        });
     }
     else legacy_390;
 

From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: profile-relative functions path
Date: Sat, 03 Jan 2015 23:06:00 +0000
Message-ID: <5564.patch.766207ca1d52@nixpkgs.nixlore.dev>
In-Reply-To: <5564@nixpkgs.nixlore.dev>
References: <5564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5564/commits/766207ca1d52db37df5ca17b9bd3bd21a03dfafd
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed mostly for autocompletion.
---
 nixos/modules/programs/zsh/zsh.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 1857371ebe8d..39f9671316ee 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -105,6 +105,10 @@ in
 
     };
 
+    environment.profileRelativeEnvVars =
+      { FPATH = [ "/share/zsh/site-functions" ];
+      };
+
     environment.etc."zshenv".text =
       ''
         # /etc/zshenv: DO NOT EDIT -- this file has been generated automatically.

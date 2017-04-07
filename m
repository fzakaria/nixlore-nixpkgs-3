From: "Timofei Kushnir" <timophey@ecotelecom.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: remove duplicate wrapperDir PATH addition
Date: Fri, 07 Apr 2017 09:53:20 +0000
Message-ID: <24703.patch.66018ff58520@nixpkgs.nixlore.dev>
In-Reply-To: <24703@nixpkgs.nixlore.dev>
References: <24703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24703/commits/66018ff585203eaa91c73521d6ed37b59c549a33
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 8a7b3ea0bfd2..152493151fd3 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -168,9 +168,6 @@ in
 
          ${cfg.extraInit}
 
-         # The setuid/setcap wrappers override other bin directories.
-         export PATH="${config.security.wrapperDir}:$PATH"
-
          # ~/bin if it exists overrides other bin directories.
          export PATH="$HOME/bin:$PATH"
        '';

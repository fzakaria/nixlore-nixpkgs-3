From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beacon, bug-hunter: un-mark broken
Date: Mon, 11 Jan 2016 10:44:18 +0000
Message-ID: <12320.patch.c493d6e69764@nixpkgs.nixlore.dev>
In-Reply-To: <12320@nixpkgs.nixlore.dev>
References: <12320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12320/commits/c493d6e69764af36f5d174aca9a2c88c3b509f85
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to successfully build, install and invoke both packages
without problems.
---
 pkgs/applications/editors/emacs-modes/elpa-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/elpa-packages.nix b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
index 2337f45c4ad6..475f7cb34762 100644
--- a/pkgs/applications/editors/emacs-modes/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
@@ -66,8 +66,6 @@ self:
     elpaPackages = super // {
       ace-window = markBroken super.ace-window;
       ada-mode = markBroken super.ada-mode;
-      beacon = markBroken super.beacon;
-      bug-hunter = markBroken super.bug-hunter;
       company-math = markBroken super.company-math;
       company-statistics = markBroken super.company-statistics;
       context-coloring = markBroken super.context-coloring;

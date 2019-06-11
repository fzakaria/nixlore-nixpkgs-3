From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melpa-stable-packages: remove unstable packages
Date: Tue, 11 Jun 2019 20:04:45 +0000
Message-ID: <62995.patch.fcbec7e738b0@nixpkgs.nixlore.dev>
In-Reply-To: <62995@nixpkgs.nixlore.dev>
References: <62995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62995/commits/fcbec7e738b0560dc42dbaee5ad18b49f42d8e0a
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During the last melpa-stable-packages update, there was an update script
invocation error which resulted in melpa-stable-packages to also include
all the unstable packages.

I have re-run the script correctly, so this commit removes all the
unstable packages that were accidentally included.
---
 .../emacs-modes/melpa-stable-generated.nix    | 54544 +---------------
 .../emacs-modes/melpa-stable-packages.nix     |     6 +-
 2 files changed, 902 insertions(+), 53648 deletions(-)

[nixlore: this patch is 2459920 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fcbec7e738b0560dc42dbaee5ad18b49f42d8e0a.patch

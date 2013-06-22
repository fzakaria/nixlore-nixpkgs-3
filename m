From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/47] Fix generate-emacs-packages.sh when called outside of the directory.
Date: Sat, 22 Jun 2013 00:04:56 +0000
Message-ID: <664.patch.32557d987886@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/32557d987886860b8d9db78763e5a603f95ce727
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 maintainers/scripts/generate-emacs-packages.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/generate-emacs-packages.sh b/maintainers/scripts/generate-emacs-packages.sh
index 9d88d53fd3df..8ec8aebea374 100755
--- a/maintainers/scripts/generate-emacs-packages.sh
+++ b/maintainers/scripts/generate-emacs-packages.sh
@@ -1,3 +1,7 @@
 #!/usr/bin/env bash
 
-emacs --batch --load generate-emacs-packages.el --eval '(nix-generate-emacs-packages)'
+DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
+
+pushd $DIR
+emacs --batch --load "$DIR/generate-emacs-packages.el" --eval '(nix-generate-emacs-packages)'
+popd

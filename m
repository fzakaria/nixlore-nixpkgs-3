From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/64] nixos: remove debug code accidentally checked in with 833a5971568f8b5ea189126d61d8461d039bb93c
Date: Fri, 13 Nov 2015 03:11:38 +0000
Message-ID: <11001.patch.0ccc515b48d1@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001/commits/0ccc515b48d193fdfac8fa596ad146491ea79711
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/bash/bash.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 033de7a1d5c9..1c3c07a1c210 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -92,7 +92,6 @@ in
         default = ''
           # Provide a nice prompt if the terminal supports it.
           if [ "$TERM" != "dumb" -o -n "$INSIDE_EMACS" ]; then
-            echo "Set prompt!"
             PROMPT_COLOR="1;31m"
             let $UID && PROMPT_COLOR="1;32m"
             PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "

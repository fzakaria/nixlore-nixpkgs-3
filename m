From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: set PS1 for xterm-256color as well
Date: Sat, 17 Sep 2016 05:07:05 +0000
Message-ID: <18687.patch.c0b416ead2f9@nixpkgs.nixlore.dev>
In-Reply-To: <18687@nixpkgs.nixlore.dev>
References: <18687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18687/commits/c0b416ead2f944a9a35a50b4bd74e2b0d984ddf5
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/bash/bash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index c09bcfb70e24..52f786392493 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -95,7 +95,7 @@ in
             PROMPT_COLOR="1;31m"
             let $UID && PROMPT_COLOR="1;32m"
             PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
-            if test "$TERM" = "xterm"; then
+            if test "$TERM" = "xterm" -o "$TERM" = "xterm-256color" -o "$TERM" = "xterm-color"; then
               PS1="\[\033]2;\h:\u:\w\007\]$PS1"
             fi
           fi

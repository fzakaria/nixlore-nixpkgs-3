From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bash: make startup guards nounset-safe
Date: Fri, 04 Sep 2026 23:12:38 +0000
Message-ID: <560032.patch.1736fa4e0f05@nixpkgs.nixlore.dev>
In-Reply-To: <560032@nixpkgs.nixlore.dev>
References: <560032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560032/commits/1736fa4e0f05e557bfdf30e079141fa6bb514751
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated profile and bashrc are valid to source after a caller enables nounset. Guard their optional one-shot markers and prompt environment before expansion while keeping the existing shell configuration contract unchanged.

Assisted-by: OpenAI Codex (gpt-5.6-sol; gpt-5.6-luna)
---
 nixos/modules/programs/bash/bash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 7a2dd745b903..e4b27d0159dc 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -86,7 +86,7 @@ in
             else
               PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\\$\[\033[0m\] "
             fi
-            if test "$TERM" = "xterm"; then
+            if test "''${TERM:-}" = "xterm"; then
               PS1="\[\033]2;\h:\u:\w\007\]$PS1"
             fi
           fi

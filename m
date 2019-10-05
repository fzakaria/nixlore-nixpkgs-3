From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system-environment: prepend wrapperDir to PATH
Date: Sat, 05 Oct 2019 00:39:50 +0000
Message-ID: <70430.patch.a5898473703b@nixpkgs.nixlore.dev>
In-Reply-To: <70430@nixpkgs.nixlore.dev>
References: <70430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70430/commits/a5898473703b4011be15dfbfab0d259ea3844ca9
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes user environment setup for sessions which doesn't successfully go
through a shell init.

Note we don't go through `sessionVariables` as we want the wrappers to have
highest priority. It would also cause wrapperDir to occur twice when in shell
sessions, as it shells use sessionVariables too while prepending wrapperDir in a
custom snippet.

In particular logging in and out of gnome-shell could result in a broken path
without this fix.
---
 nixos/modules/config/system-environment.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
index 361c3cfc553d..4888740ba3d5 100644
--- a/nixos/modules/config/system-environment.nix
+++ b/nixos/modules/config/system-environment.nix
@@ -88,6 +88,13 @@ in
           (mapAttrsToList pamVariable
           (zipAttrsWith (n: concatLists)
             [
+              # Make sure security wrappers are prioritized without polluting
+              # shell environments with an extra entry. Sessions which depend on
+              # pam for its environment will otherwise have eg. broken sudo. In
+              # particular Gnome Shell sometimes fails to source a proper
+              # environment from a shell.
+              { PATH = [ config.security.wrapperDir ]; }
+
               (mapAttrs (n: toList) cfg.sessionVariables)
               suffixedVariables
             ]));

From: "Lukas Gierth" <lukas.gierth@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] purple-ssh: fix test failures on nix-darwin
Date: Fri, 13 Nov 2026 09:06:13 +0000
Message-ID: <587566.patch.6b6aa62b668b@nixpkgs.nixlore.dev>
In-Reply-To: <587566@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566/commits/6b6aa62b668b29091534f40393e130d59aeb031a
X-GitHub-Login: lukasgierth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113090613.MrqGLYoJ6FPO1rlWN1Sq5xdZ8nHtxuqSzRnmT4rY34k@z>

nix-darwin's /etc/zshenv replaces PATH in every zsh, `zsh -c` included, so
the fake docker the container tests put in PATH is not found and
containers::tests::list_cmd_lists_containers_in_every_local_login_shell
fails on /bin/zsh (6538 passed, 1 failed). Exporting
__NIX_DARWIN_SET_ENVIRONMENT_DONE in preCheck skips that setup; all 6539
tests pass. The sandboxed darwin builders have no nix-darwin, so they are
unaffected.

Co-authored-by: Pi AI Agent (deepseek-v4.1-flash-1017) <pi@users.noreply.local>
---
 pkgs/by-name/pu/purple-ssh/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pu/purple-ssh/package.nix b/pkgs/by-name/pu/purple-ssh/package.nix
index ed52b5f06d41..f104253556d2 100644
--- a/pkgs/by-name/pu/purple-ssh/package.nix
+++ b/pkgs/by-name/pu/purple-ssh/package.nix
@@ -37,6 +37,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
 
+  # nix-darwin's /etc/zshenv replaces PATH, hiding the test's fake docker.
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export __NIX_DARWIN_SET_ENVIRONMENT_DONE=1
+  '';
+
   nativeCheckInputs = [
     openssh
     writableTmpDirAsHomeHook

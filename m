From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] prl-tools: remove broken pm-utils hibernate hook
Date: Sun, 11 Jan 2026 05:18:01 +0000
Message-ID: <478929.patch.3ae22a699039@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/3ae22a6990390af3cd8610c41491176090bbb10e
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 71a4e2e9bcc3 removed `mkdir -p $out/etc/pm/sleep.d` before
`install -Dm644 ../99prltoolsd-hibernate $out/etc/pm/sleep.d`, which
installed the script as a regular non-executable file at
`$out/etc/pm/sleep.d`.

Since NixOS does not use legacy pm-utils hooks under `etc/pm/sleep.d`,
remove the dead hook installation.

Assisted-by: Oh My Pi (Gemini 4 Neon, GPT-6.3 Astra)
---
 pkgs/by-name/pr/prl-tools/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
index 88e60ba12806..65a3b840fa90 100644
--- a/pkgs/by-name/pr/prl-tools/package.nix
+++ b/pkgs/by-name/pr/prl-tools/package.nix
@@ -134,11 +134,6 @@ stdenv.mkDerivation (finalAttrs: {
           --prefix LD_LIBRARY_PATH ':' "${libPath}" \
           --prefix PATH ':' "${scriptPath}"
       done
-
-      substituteInPlace ../99prltoolsd-hibernate \
-        --replace-fail "/bin/bash" "${bash}/bin/bash"
-
-      install -Dm644 ../99prltoolsd-hibernate $out/etc/pm/sleep.d
     )
 
     runHook postInstall

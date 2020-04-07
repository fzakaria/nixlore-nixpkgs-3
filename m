From: "Sebastian Nagel" <sebastian.nagel@ncoding.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-syntax-highlighting: add -share script
Date: Tue, 07 Apr 2020 16:41:55 +0000
Message-ID: <84627.patch.b8a212f625b5@nixpkgs.nixlore.dev>
In-Reply-To: <84627@nixpkgs.nixlore.dev>
References: <84627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84627/commits/b8a212f625b5eebe3c28a62c6736674cd516dd40
X-GitHub-Login: ch1bo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `zsh-syntax-highlighting-share` helper and update documentation
for [Interactive shell helpers]
(https://nixos.org/nixpkgs/manual/#sec-shell-helpers)
---
 doc/builders/packages/shell-helpers.xml             | 10 ++++++++++
 pkgs/shells/zsh/zsh-syntax-highlighting/default.nix | 13 ++++++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/doc/builders/packages/shell-helpers.xml b/doc/builders/packages/shell-helpers.xml
index cb70d527d67b..85426fbc8103 100644
--- a/doc/builders/packages/shell-helpers.xml
+++ b/doc/builders/packages/shell-helpers.xml
@@ -16,6 +16,16 @@
      <literal>fzf</literal>: <command>fzf-share</command>
     </para>
    </listitem>
+   <listitem>
+    <para>
+     <literal>zsh-autoenv</literal>: <command>zsh-autoenv-share</command>
+    </para>
+   </listitem>
+   <listitem>
+    <para>
+     <literal>zsh-syntax-highlighting</literal>: <command>zsh-syntax-highlighting-share</command>
+    </para>
+   </listitem>
   </itemizedlist>
   E.g. <literal>autojump</literal> can then used in the .bashrc like this:
 <screen>
diff --git a/pkgs/shells/zsh/zsh-syntax-highlighting/default.nix b/pkgs/shells/zsh/zsh-syntax-highlighting/default.nix
index 906352b8b3e0..a5204ac78e71 100644
--- a/pkgs/shells/zsh/zsh-syntax-highlighting/default.nix
+++ b/pkgs/shells/zsh/zsh-syntax-highlighting/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, zsh }:
+{ stdenv, fetchFromGitHub, runtimeShell, zsh }:
 
 # To make use of this derivation, use the `programs.zsh.enableSyntaxHighlighting` option
 
@@ -17,6 +17,17 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "PREFIX=$(out)" ];
 
+  postInstall = ''
+    mkdir -p $out/bin
+    cat <<SCRIPT > $out/bin/zsh-syntax-highlighting-share
+    #!${runtimeShell}
+    # Run this script to find the zsh-syntax-highlighting shared folder where
+    # all the shell integration scripts are living.
+    echo $out/share/zsh-syntax-highlighting
+    SCRIPT
+    chmod +x $out/bin/zsh-syntax-highlighting-share
+  '';
+
   meta = with stdenv.lib; {
     description = "Fish shell like syntax highlighting for Zsh";
     homepage = "https://github.com/zsh-users/zsh-syntax-highlighting";

From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weechat: Put python interpreter in path
Date: Thu, 22 Mar 2018 13:01:06 +0000
Message-ID: <37622.patch.0a43f547a3b6@nixpkgs.nixlore.dev>
In-Reply-To: <37622@nixpkgs.nixlore.dev>
References: <37622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37622/commits/0a43f547a3b6ca196ad4a03ac265fc75d751ea4c
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #11646
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 43eafa860d22..422f3c14b872 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -80,6 +80,7 @@ let
 in if configure == null then weechat else
   let
     perlInterpreter = perl;
+    pythonInterpreter = python;
     config = configure {
       availablePlugins = let
           simplePlugin = name: {pluginFile = "${weechat.${name}}/lib/weechat/plugins/${name}.so";};
@@ -87,6 +88,9 @@ in if configure == null then weechat else
           lib.optionalAttrs pythonSupport {
             python = {
               pluginFile = "${weechat.python}/lib/weechat/plugins/python.so";
+              extraEnv = ''
+                export PATH="${pythonInterpreter}/bin:$PATH"
+              '';
               withPackages = pkgsFun: (python // {
                 extraEnv = ''
                   export PYTHONHOME="${pythonPackages.python.withPackages pkgsFun}"

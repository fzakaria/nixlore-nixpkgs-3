From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add licenseCheckPredicate for arbitrary license checks
Date: Sun, 27 Oct 2019 11:30:05 +0000
Message-ID: <72079.patch.2a60ff57d8c3@nixpkgs.nixlore.dev>
In-Reply-To: <72079@nixpkgs.nixlore.dev>
References: <72079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72079/commits/2a60ff57d8c3bade132b188e331230a9cfd3d80a
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to implement custom whitelisting and blacklisting,
e.g. to allow exceptions for certain packages.
---
 doc/configuration.xml              | 5 +++++
 pkgs/stdenv/generic/check-meta.nix | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index a68ae739f52e..a5f2dea7d73b 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -171,6 +171,11 @@
 </programlisting>
     </para>
    </listitem>
+   <listitem>
+    <para>
+      One further option is to use <literal>licenseCheckPredicate</literal> for arbitrary checks.  It should be set to a function which accepts derivation attributes and returns a boolean to indicate whether the check succeeded.
+    </para>
+   </listitem>
   </itemizedlist>
 
   <para>
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index b754230b0be9..2e83e419c651 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -18,6 +18,7 @@ let
 
   whitelist = config.whitelistedLicenses or [];
   blacklist = config.blacklistedLicenses or [];
+  licenseCheckPredicate = config.licenseCheckPredicate or (x: true);
 
   onlyLicenses = list:
     lib.lists.all (license:
@@ -230,6 +231,8 @@ let
       { valid = false; reason = "unfree"; errormsg = "has an unfree license (‘${showLicense attrs.meta.license}’)"; }
     else if hasBlacklistedLicense attrs then
       { valid = false; reason = "blacklisted"; errormsg = "has a blacklisted license (‘${showLicense attrs.meta.license}’)"; }
+    else if hasLicense attrs && !(licenseCheckPredicate attrs) then
+      { valid = false; reason = "blacklisted"; errormsg = "failed licenseCheckPredicate (‘${showLicense attrs.meta.license}’)"; }
     else if !allowBroken && attrs.meta.broken or false then
       { valid = false; reason = "broken"; errormsg = "is marked as broken"; }
     else if !allowUnsupportedSystem &&

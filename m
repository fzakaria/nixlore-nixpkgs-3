From: "DavHau" <42246742+DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] replace nix-shell with nix run
Date: Mon, 11 Nov 2019 12:18:59 +0000
Message-ID: <73217.patch.e4c26a9a205d@nixpkgs.nixlore.dev>
In-Reply-To: <73217@nixpkgs.nixlore.dev>
References: <73217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73217/commits/e4c26a9a205df348b969e97c1c7db873be51dfcf
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suggestion from review
---
 doc/contributing/submitting-changes.xml | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
index 1e8312395f01..0a652aef9232 100644
--- a/doc/contributing/submitting-changes.xml
+++ b/doc/contributing/submitting-changes.xml
@@ -298,19 +298,17 @@ Additional information.
 
    <para>
     review changes from pull request number 12345:
-<screen>nix-shell -p nix-review --run "nix-review pr 12345"</screen>
+<screen>nix run nixpkgs.nix-review -c nix-review pr 12345</screen>
    </para>
 
    <para>
     review uncommitted changes:
-<screen>nix-shell -p nix-review --run "nix-review wip"</screen>
+<screen>nix run nixpkgs.nix-review -c nix-review wip</screen>
    </para>
 
    <para>
     review changes from last commit:
-<screen>nix-shell -p nix-review --run "nix-review rev HEAD"</screen>
-   </para>
-  </section>
+<screen>nix run nixpkgs.nix-review -c nix-review rev HEAD</screen>
 
   <section xml:id="submitting-changes-tested-execution">
    <title>Tested execution of all binary files (usually in <filename>./result/bin/</filename>)</title>

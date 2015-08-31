From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add note about using profiledHaskellPackages
Date: Mon, 31 Aug 2015 11:00:03 +0000
Message-ID: <9573.patch.4f4bf1f79c68@nixpkgs.nixlore.dev>
In-Reply-To: <9573@nixpkgs.nixlore.dev>
References: <9573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9573/commits/4f4bf1f79c682afb56625fa38c64755304177c95
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/haskell-users-guide.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/haskell-users-guide.xml b/doc/haskell-users-guide.xml
index 803efbab695a..c3d4ae8fb51a 100644
--- a/doc/haskell-users-guide.xml
+++ b/doc/haskell-users-guide.xml
@@ -600,6 +600,12 @@ $ nix-shell &quot;&lt;nixpkgs&gt;&quot; -A haskellPackages.bar.env
   };
 }
 </programlisting>
+    <para>
+        Then, replace instances of <literal>haskellPackages</literal> in the
+        <literal>cabal2nix</literal>-generated <literal>default.nix</literal>
+        or <literal>shell.nix</literal> files with
+        <literal>profiledHaskellPackages</literal>.
+    </para>
   </section>
   <section xml:id="how-to-override-package-versions-in-a-compiler-specific-package-set">
     <title>How to override package versions in a compiler-specific

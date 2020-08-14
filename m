From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc-crossref can't be built, since it requires pandoc < 2.5, and nixpkgs pandoc is 2.5
Date: Fri, 14 Aug 2020 14:07:06 +0000
Message-ID: <53998.c674092301@nixpkgs.nixlore.dev>
In-Reply-To: <53998@nixpkgs.nixlore.dev>
References: <53998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53998#issuecomment-674092301
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was fixed but it broke again. We now have `pandoc-crossref` 0.3.7.0, which [requires](https://github.com/lierdakil/pandoc-crossref/blob/v0.3.7.0/package.yaml#L21) pandoc 2.10 but Stackage LTS has 2.9.2.1.

You would need patch like

```patch
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1423,6 +1423,11 @@ self: super: {
     jira-wiki-markup = self.jira-wiki-markup_1_3_2;
   };
 
+  pandoc-crossref = super.pandoc-crossref.override {
+    pandoc = self.pandoc_2_10_1;
+    pandoc-types = self.pandoc-types_1_21;
+  };
+
   # Apply version-bump patch that is not contained in released version yet.
   # Upstream PR: https://github.com/srid/neuron/pull/304
   neuron = (appendPatch super.neuron (pkgs.fetchpatch {
```

But of course it will break in the next upgrade (`pandoc` is taken from Stackage LTS since it is available there but `pandoc-crossref` is not so it is taken from Hackage). Long term solution would be getting it to Stackage package set, which is consistent.

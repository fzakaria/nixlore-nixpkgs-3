From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Sun, 04 Sep 2016 17:43:16 +0000
Message-ID: <16391.c244617398@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-244617398
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the diff I had to do to get the project building again:

```
diff --git a/src/doc/default.nix b/src/doc/default.nix
index 673d319..e3529f8 100644
--- a/src/doc/default.nix
+++ b/src/doc/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {

   buildInputs = [ ditaa pandoc git
    (texlive.combine {
-      inherit (texlive) scheme-small luatex luatexbase sectsty titlesec cprotect bigfoot titling droid;
+      inherit (texlive) scheme-small luatex luatexbase sectsty titlesec cprotect bigfoot titling droid luatex-def ctablestack;
     })
   ];
```

If we document such changes will be needed, +1 to merge this.

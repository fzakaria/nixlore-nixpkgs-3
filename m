From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to texlive-poppler-0.64.patch is broken
Date: Sat, 08 Dec 2018 13:51:40 +0000
Message-ID: <51722.c445460822@nixpkgs.nixlore.dev>
In-Reply-To: <51722@nixpkgs.nixlore.dev>
References: <51722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51722#issuecomment-445460822
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another alternative is add the commit rev
```diff
diff --git i/pkgs/tools/typesetting/tex/texlive/bin.nix w/pkgs/tools/typesetting/tex/texlive/bin.nix
index 73d8b6d0edb..29a7f05af07 100644
--- i/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ w/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -29,7 +29,7 @@ let
     patches = [
       (fetchurl {
         name = "texlive-poppler-0.64.patch";
-        url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/texlive-poppler-0.64.patch?h=packages/texlive-bin;
+        url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/texlive-poppler-0.64.patch?h=packages/texlive-bin&id=da56abf0f8a1e85daca0ec0f031b8fa268519e6b;
         sha256 = "0443d074zl3c5raba8jyhavish706arjcd80ibb84zwnwck4ai0w";
       })
       (fetchurl {
```
which seems to have the same hash
```
$ nix-prefetch-url --name test.patch 'https://git.archlinux.org/svntogit/packages.git/plain/trunk/texlive-poppler-0.64.patch?h=packages/texlive-bin&id=da56abf0f8a1e85daca0ec0f031b8fa268519e6'
path is '/nix/store/aqdp6nla643jb6niyprmkdhbl5rc2c1v-test.patch'
0443d074zl3c5raba8jyhavish706arjcd80ibb84zwnwck4ai0w

```

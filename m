From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciiquarium: init at 1.1
Date: Sat, 26 Jan 2019 22:54:31 +0000
Message-ID: <54224.c457873190@nixpkgs.nixlore.dev>
In-Reply-To: <54224@nixpkgs.nixlore.dev>
References: <54224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54224#issuecomment-457873190
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome package! Here's some suggested changes:

```diff
diff --git a/pkgs/applications/misc/asciiquarium/default.nix b/pkgs/applications/misc/asciiquarium/default.nix
index 52af1ff0234..912f18890b5 100644
--- a/pkgs/applications/misc/asciiquarium/default.nix
+++ b/pkgs/applications/misc/asciiquarium/default.nix
@@ -5,19 +5,18 @@ in stdenv.mkDerivation {
   name = "asciiquarium-${version}";
   src = fetchurl {
     url = "https://robobunny.com/projects/asciiquarium/asciiquarium_${version}.tar.gz";
-    sha256 = "sha256:0qfkr5b7sxzi973nh0h84blz2crvmf28jkkgaj3mxrr56mhwc20v";
+    sha256 = "0qfkr5b7sxzi973nh0h84blz2crvmf28jkkgaj3mxrr56mhwc20v";
   };

-  buildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ perlPackages.perl ];

-  phases = "unpackPhase installPhase";
   installPhase = ''
     mkdir -p $out/bin
     cp asciiquarium $out/bin
     chmod +x $out/bin/asciiquarium
     wrapProgram $out/bin/asciiquarium \
-      --prefix PATH : ${perlPackages.perl}/bin/path \
-      --prefix PERL5LIB : ${perlPackages.makeFullPerlPath [ perlPackages.TermAnimation ] }
+      --set PERL5LIB ${perlPackages.makeFullPerlPath [ perlPackages.TermAnimation ] }
   '';

   meta = with stdenv.lib; {
```

Short explanations:
- "sha256:" isn't needed
- Because `makeWrapper` is called at build time, it should be in nativeBuildInputs (for cross compilation)
- In nixpkgs, we usually patch shebangs directly instead of setting PATH, and this even happens automatically if you use standard phases (by not setting `phases` explicitly) and add `perl` to `buildInputs`. The package wouldn't work without this because I had a perl in $PATH already. This fixes it.
- I `--set` `PERL5LIB` because there's no point in prefixing it

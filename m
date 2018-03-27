From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual fails to build on master
Date: Tue, 27 Mar 2018 17:58:21 +0000
Message-ID: <37903.c376618117@nixpkgs.nixlore.dev>
In-Reply-To: <37903@nixpkgs.nixlore.dev>
References: <37903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37903#issuecomment-376618117
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related. After recent changes to `master` SLNOS manual builds started to fail too.

The errors look like this
```screen
runtime error: file /nix/store/<censored>-docbook-xsl-ns-1.79.1/xml/xsl/docbook/lib/lib.xsl line 60 element choose
xsltApplySequenceConstructor: A potential infinite template recursion was detected.
You can adjust xsltMaxDepth (--maxdepth) in order to raise the maximum number of nested template calls and variables/params (currently set to 3000).
Templates:
#0 name string.subst 
#1 name string.subst 
#2 name string.subst 
#3 name string.subst 
#4 name string.subst 
#5 name string.subst 
#6 name string.subst 
#7 name string.subst 
#8 name string.subst 
#9 name string.subst 
#10 name string.subst 
#11 name string.subst 
#12 name string.subst 
#13 name string.subst 
#14 name string.subst 
Variables:
#0
replacement 
target 
string 
#1
target 
string 
#2
string 
#3
<etc>
```
I thought that maybe SLNOS f*cked something up in a docstring somewhere and bisected it to some commit that started triggering the bug, but applying that commit with its deps to master didn't produce any errors. Eventually I discovered that applying enough nixos-related commits from SLNOS to master in any order triggered the bug (seriously).

The fix that helped SLNOS to start building again was
```diff
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index aaaaaaaaaaa..bbbbbbbbbbb 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -302,20 +302,21 @@ in rec {
   # Generate the NixOS manpages.
   manpages = runCommand "nixos-manpages"
     { inherit sources;
       nativeBuildInputs = [ buildPackages.libxml2.bin buildPackages.libxslt.bin ];
       allowedReferences = ["out"];
     }
     ''
       # Generate manpages.
       mkdir -p $out/share/man
       xsltproc --nonet \
+        --maxdepth 6000 \
         --param man.output.in.separate.dir 1 \
         --param man.output.base.dir "'$out/share/man/'" \
         --param man.endnotes.are.numbered 0 \
         --param man.break.after.slash 1 \
         --stringparam target.database.document "${olinkDB}/olinkdb.xml" \
         ${docbook5_xsl}/xml/xsl/docbook/manpages/docbook.xsl \
         ${manual-combined}/man-pages-combined.xml
     '';
 
 }
```
(It like pretty much proposes this fix in the error message above, duh. But I spent three hours bisecting like an idiot instead.)

I guess that either nixos added some unrelated module which now pushes it over the `maxdepth` edge when applying enough patches from SLNOS or the manual builder got really inefficient recently. I did notice that `nix-build -A config.system.build.manual.manpages ./nixos/default.nix` does take quite walltime to build on `master`, which is the main reason why bisecting took so long, but I'm too lazy to investigate further.

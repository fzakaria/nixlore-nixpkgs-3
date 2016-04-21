From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo vm: Add cairo as runtime dependency
Date: Thu, 21 Apr 2016 13:14:04 +0000
Message-ID: <14414.c212913421@nixpkgs.nixlore.dev>
In-Reply-To: <14414@nixpkgs.nixlore.dev>
References: <14414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14414#issuecomment-212913421
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a follow-on question if I may take up more of your time

sure

> I have a first "alpha" version of a Pharo application that I want to distribute now. I would like to make it very easy to install on Linux and OSX. I am thinking that nixpkgs is a suitable distribution mechanism

I agree, but not for Windows. The problem with Pharo, is that it ships with different source files for Linux and OS X. Currently, the pharo-vm nixkgs derivation only builds the sources for Linux (http://files.pharo.org/vm/src/vm-unix-sources/blessed/). Work must be done if nixpkgs is going to be used to install Pharo on OS X.

> (I know that Pharo has other options but I have found them a bit painful personally.)

the PharoLauncher has a Windows installer, an OS X dmg and Linux packages for several distributions. That's the more user friendly because this is what users typically expect on each platform.

Look here for more information:
- http://www.smalltalkhub.com/#!/~Pharo/PharoLauncher
- https://github.com/pharo-project/pharo-ci/tree/master/ci-jobs/pharo
- https://ci.inria.fr/pharo/view/all/job/Launcher/
- https://ci.inria.fr/pharo/view/all/job/Launcher-Mac/
- https://ci.inria.fr/pharo/view/all/job/Launcher-Win/

> The first thing I need to do is make my image find libcairo. If I understand correctly I should update the derivation that builds the Pharo VM to create a text file listing the location of the libraries. Is that correct?

yes

> (Or would I do this with a new derivation that separately creates just the text file?

no, it can be part of the same derivation

> ) If you have any hints on how to do this I would be grateful - including at what path I could store this text file such that the image can find it.

``` patch
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     mimeType = "application/x-pharo-image";
   };

+  libraries = ''
+    cairo=${cairo}
+  '';
+
   # Building
   preConfigure = ''
     cd build/
@@ -66,6 +70,8 @@ stdenv.mkDerivation rec {
     chmod +x $prefix/bin/${binary-basename}-x $prefix/bin/${binary-basename}-nox

     ln -s "${pharo-share}/lib/"*.sources $prefix/lib/$name
+
+    echo $libraries > $prefix/lib/$name/libraries.txt
```

> The second thing I need to do would seem to be automating the bootstrapping of the image. Just now I have started with the Moose-6.0 image (~100MB w/ changes file) and then hacked on that (somehow my image has ballooned to 942MB).

do you have a configuration? That's the first and most important step. Read the Metacello chapter of the [Deep into Pharo book](http://books.pharo.org/deep-into-pharo/). You can generate a configuration using Versionner (provided with all Pharo images).

> I probably need to start with a more streamlined base image, run some headless code to merge in the right version of my software and run the test suite

use our Jenkins servers to build that automatically: https://ci.inria.fr/pharo-contribution/. You can copy the JobTemplate template.

> , then produce a modestly sized image for nixpkgs. Does that sound right?

that's what I would do

> This would be a longer term activity but any relevant links would be appreciated!

please continue asking me questions. But maybe emails (private or in a mailing list) would be more appropriate.

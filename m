From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scribus fails to build on unstable
Date: Fri, 20 Mar 2020 15:47:29 +0000
Message-ID: <83003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83003
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`$ nix-env -i scribus` fails during compilation.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -i scribus

**Expected behavior**
Scribus should be build (and cached in binary cache)

**Error**
```
/build/scribus-1.5.5/scribus/plugins/import/pdf/slaoutput.cpp: In member function 'void SlaOutputDev::startDoc(PDFDoc*, XRef*, Catalog*)':
/build/scribus-1.5.5/scribus/plugins/import/pdf/slaoutput.cpp:1232:16: error: 'class GlobalParams' has no member named 'getEnableFreeType'
 1232 |  globalParams->getEnableFreeType(),
      |                ^~~~~~~~~~~~~~~~~
[ 91%] Linking CXX shared module libimportidml.so
make[2]: *** [scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/build.make:114: scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/slaoutput.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3131: scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 91%] Building CXX object scribus/plugins/barcodegenerator/CMakeFiles/barcodegenerator.dir/barcodegeneratorrenderthread.cpp.o
[ 91%] Built target importidml
[ 91%] Building CXX object scribus/plugins/import/odg/CMakeFiles/importodg.dir/moc_importodg.cpp.o
[ 91%] Linking CXX shared module libimportai.so
[ 91%] Linking CXX shared module libuniconvertorplugin.so
[ 91%] Building CXX object scribus/plugins/import/wpg/CMakeFiles/importwpg.dir/moc_importwpg.cpp.o
[ 91%] Building CXX object scribus/plugins/import/odg/CMakeFiles/importodg.dir/moc_importodgplugin.cpp.o
[ 91%] Linking CXX shared module libimportemf.so
[ 91%] Linking CXX shared module libimportpages.so
[ 91%] Built target uniconvertorplugin
[ 91%] Building CXX object scribus/plugins/import/wpg/CMakeFiles/importwpg.dir/moc_importwpgplugin.cpp.o
[ 91%] Built target importai
[ 91%] Building CXX object scribus/plugins/barcodegenerator/CMakeFiles/barcodegenerator.dir/moc_barcode.cpp.o
[ 91%] Building CXX object scribus/plugins/barcodegenerator/CMakeFiles/barcodegenerator.dir/moc_barcodegenerator.cpp.o
[ 91%] Built target importpages
[ 91%] Building CXX object scribus/plugins/barcodegenerator/CMakeFiles/barcodegenerator.dir/moc_barcodegeneratorrenderthread.cpp.o
[ 91%] Built target importemf
[ 91%] Building CXX object scribus/plugins/import/xps/CMakeFiles/importxps.dir/importxpsplugin.cpp.o
[ 91%] Building CXX object scribus/plugins/import/xps/CMakeFiles/importxps.dir/xpsimportoptions.cpp.o
[ 91%] Building CXX object scribus/plugins/import/xps/CMakeFiles/importxps.dir/moc_importxps.cpp.o
[ 91%] Building CXX object scribus/plugins/import/xps/CMakeFiles/importxps.dir/moc_importxpsplugin.cpp.o
[ 91%] Building CXX object scribus/plugins/import/xfig/CMakeFiles/importxfig.dir/importxfigplugin.cpp.o
[ 91%] Building CXX object scribus/plugins/import/xfig/CMakeFiles/importxfig.dir/moc_importxfig.cpp.o
[ 91%] Building CXX object scribus/plugins/import/xfig/CMakeFiles/importxfig.dir/moc_importxfigplugin.cpp.o
[ 91%] Building CXX object scribus/plugins/import/xps/CMakeFiles/importxps.dir/moc_xpsimportoptions.cpp.o
[ 91%] Building CXX object scribus/plugins/import/xar/CMakeFiles/importxar.dir/importxarplugin.cpp.o
[ 91%] Linking CXX shared module libimportodg.so
[ 91%] Linking CXX shared module libimportwpg.so
[ 91%] Building CXX object scribus/plugins/import/svm/CMakeFiles/importsvm.dir/importsvmplugin.cpp.o
[ 91%] Built target importodg
[ 91%] Building CXX object scribus/plugins/import/svm/CMakeFiles/importsvm.dir/moc_importsvm.cpp.o
[ 91%] Building CXX object scribus/plugins/import/svm/CMakeFiles/importsvm.dir/moc_importsvmplugin.cpp.o
[ 91%] Built target importwpg
[ 92%] Building CXX object scribus/plugins/import/xar/CMakeFiles/importxar.dir/moc_importxar.cpp.o
[ 92%] Building CXX object scribus/plugins/import/xar/CMakeFiles/importxar.dir/moc_importxarplugin.cpp.o
[ 92%] Building CXX object scribus/plugins/import/viva/CMakeFiles/importviva.dir/importvivaplugin.cpp.o
[ 92%] Building CXX object scribus/plugins/import/viva/CMakeFiles/importviva.dir/moc_importviva.cpp.o
[ 92%] Building CXX object scribus/plugins/import/viva/CMakeFiles/importviva.dir/moc_importvivaplugin.cpp.o
[ 92%] Linking CXX shared module libbarcodegenerator.so
[ 92%] Linking CXX shared module libimportxfig.so
[ 92%] Built target barcodegenerator
[ 92%] Built target importxfig
[ 93%] Linking CXX shared module libimportsvm.so
[ 93%] Linking CXX shared module libimportxar.so
[ 93%] Linking CXX shared module libimportviva.so
[ 94%] Linking CXX shared module libimportxps.so
[ 94%] Built target importsvm
[ 94%] Built target importviva
[ 94%] Built target importxar
[ 94%] Built target importxps
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/9qwl54cvym0dzrdlppr99ssf047sqny4-scribus-1.5.5.drv' failed with exit code 2
error: build of '/nix/store/9qwl54cvym0dzrdlppr99ssf047sqny4-scribus-1.5.5.drv' failed
```
**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 20.09pre217446.ddf87fb1baf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(marek): `"nixos-20.03pre212208.8130f3c1c2b"`
 - channels(root): `"nixos-20.09pre217446.ddf87fb1baf, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: scribus
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83003

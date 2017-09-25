From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QtCreator fails to build
Date: Mon, 25 Sep 2017 09:14:48 +0000
Message-ID: <29767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29767
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

QtCreator fails to build

### Steps to reproduce

Add qtcreator to your configuration nix and let it build:
```
="../share/doc/qtcreator"' -DIDE_LIBRARY_BASENAME=\"lib\" -DQT_CREATOR -DQT_NO_CAST_TO_ASCII -DQT_RESTRICTED_CAST_FROM_ASCII -DQT_DISABLE_DEPRECATED_BEFORE=0x050600 -DQT_USE_FAST_OPERATOR_PLUS -DQT_USE_FAST_CONCATENATION -DQT_CLUCENE_SUPPORT -DHELP_LIBRARY -DQT_NO_DEBUG -DQT_PLUGIN -DQT_HELP_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_SQL_LIB -DQT_NETWORK_LIB -DQT_CONCURRENT_LIB -DQT_CORE_LIB -I. -I../../../src -I../../../src -I../../libs -I/tmp/nix-build-qtcreator-4.4.0.drv-0/qt-creator-opensource-src-4.4.0/tools -I../../plugins -I. -I../../shared/help -I../../shared -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtHelp -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtPrintSupport -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtWidgets -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtGui -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtSql -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtNetwork -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtConcurrent -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtCore -I.moc/release-shared -isystem /nix/store/3bvjrixiqzsmfbrc3iqzm4jz1dry87gg-mesa-noglu-17.1.9-dev/include -I.uic -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/mkspecs/linux-g++ -o .obj/release-shared/helpmode.o helpmode.cpp
g++ -c -pipe -O2 -std=gnu++1y -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -D'RELATIVE_PLUGIN_PATH="../lib/qtcreator/plugins"' -D'RELATIVE_LIBEXEC_PATH="../libexec/qtcreator"' -D'RELATIVE_DATA_PATH="../share/qtcreator"' -D'RELATIVE_DOC_PATH="../share/doc/qtcreator"' -DIDE_LIBRARY_BASENAME=\"lib\" -DQT_CREATOR -DQT_NO_CAST_TO_ASCII -DQT_RESTRICTED_CAST_FROM_ASCII -DQT_DISABLE_DEPRECATED_BEFORE=0x050600 -DQT_USE_FAST_OPERATOR_PLUS -DQT_USE_FAST_CONCATENATION -DQT_CLUCENE_SUPPORT -DHELP_LIBRARY -DQT_NO_DEBUG -DQT_PLUGIN -DQT_HELP_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_SQL_LIB -DQT_NETWORK_LIB -DQT_CONCURRENT_LIB -DQT_CORE_LIB -I. -I../../../src -I../../../src -I../../libs -I/tmp/nix-build-qtcreator-4.4.0.drv-0/qt-creator-opensource-src-4.4.0/tools -I../../plugins -I. -I../../shared/help -I../../shared -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtHelp -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtPrintSupport -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtWidgets -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtGui -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtSql -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtNetwork -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtConcurrent -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtCore -I.moc/release-shared -isystem /nix/store/3bvjrixiqzsmfbrc3iqzm4jz1dry87gg-mesa-noglu-17.1.9-dev/include -I.uic -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/mkspecs/linux-g++ -o .obj/release-shared/helpplugin.o helpplugin.cpp
g++ -c -pipe -O2 -std=gnu++1y -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -D'RELATIVE_PLUGIN_PATH="../lib/qtcreator/plugins"' -D'RELATIVE_LIBEXEC_PATH="../libexec/qtcreator"' -D'RELATIVE_DATA_PATH="../share/qtcreator"' -D'RELATIVE_DOC_PATH="../share/doc/qtcreator"' -DIDE_LIBRARY_BASENAME=\"lib\" -DQT_CREATOR -DQT_NO_CAST_TO_ASCII -DQT_RESTRICTED_CAST_FROM_ASCII -DQT_DISABLE_DEPRECATED_BEFORE=0x050600 -DQT_USE_FAST_OPERATOR_PLUS -DQT_USE_FAST_CONCATENATION -DQT_CLUCENE_SUPPORT -DHELP_LIBRARY -DQT_NO_DEBUG -DQT_PLUGIN -DQT_HELP_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_SQL_LIB -DQT_NETWORK_LIB -DQT_CONCURRENT_LIB -DQT_CORE_LIB -I. -I../../../src -I../../../src -I../../libs -I/tmp/nix-build-qtcreator-4.4.0.drv-0/qt-creator-opensource-src-4.4.0/tools -I../../plugins -I. -I../../shared/help -I../../shared -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtHelp -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtPrintSupport -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtWidgets -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtGui -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtSql -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtNetwork -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtConcurrent -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtCore -I.moc/release-shared -isystem /nix/store/3bvjrixiqzsmfbrc3iqzm4jz1dry87gg-mesa-noglu-17.1.9-dev/include -I.uic -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/mkspecs/linux-g++ -o .obj/release-shared/helpviewer.o helpviewer.cpp
g++ -c -pipe -O2 -std=gnu++1y -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -D'RELATIVE_PLUGIN_PATH="../lib/qtcreator/plugins"' -D'RELATIVE_LIBEXEC_PATH="../libexec/qtcreator"' -D'RELATIVE_DATA_PATH="../share/qtcreator"' -D'RELATIVE_DOC_PATH="../share/doc/qtcreator"' -DIDE_LIBRARY_BASENAME=\"lib\" -DQT_CREATOR -DQT_NO_CAST_TO_ASCII -DQT_RESTRICTED_CAST_FROM_ASCII -DQT_DISABLE_DEPRECATED_BEFORE=0x050600 -DQT_USE_FAST_OPERATOR_PLUS -DQT_USE_FAST_CONCATENATION -DQT_CLUCENE_SUPPORT -DHELP_LIBRARY -DQT_NO_DEBUG -DQT_PLUGIN -DQT_HELP_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_SQL_LIB -DQT_NETWORK_LIB -DQT_CONCURRENT_LIB -DQT_CORE_LIB -I. -I../../../src -I../../../src -I../../libs -I/tmp/nix-build-qtcreator-4.4.0.drv-0/qt-creator-opensource-src-4.4.0/tools -I../../plugins -I. -I../../shared/help -I../../shared -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtHelp -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtPrintSupport -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtWidgets -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtGui -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtSql -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtNetwork -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtConcurrent -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtCore -I.moc/release-shared -isystem /nix/store/3bvjrixiqzsmfbrc3iqzm4jz1dry87gg-mesa-noglu-17.1.9-dev/include -I.uic -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/mkspecs/linux-g++ -o .obj/release-shared/openpagesmanager.o openpagesmanager.cpp
g++ -c -pipe -O2 -std=gnu++1y -fvisibility=hidden -fvisibility-inlines-hidden -Wall -W -D_REENTRANT -fPIC -D'RELATIVE_PLUGIN_PATH="../lib/qtcreator/plugins"' -D'RELATIVE_LIBEXEC_PATH="../libexec/qtcreator"' -D'RELATIVE_DATA_PATH="../share/qtcreator"' -D'RELATIVE_DOC_PATH="../share/doc/qtcreator"' -DIDE_LIBRARY_BASENAME=\"lib\" -DQT_CREATOR -DQT_NO_CAST_TO_ASCII -DQT_RESTRICTED_CAST_FROM_ASCII -DQT_DISABLE_DEPRECATED_BEFORE=0x050600 -DQT_USE_FAST_OPERATOR_PLUS -DQT_USE_FAST_CONCATENATION -DQT_CLUCENE_SUPPORT -DHELP_LIBRARY -DQT_NO_DEBUG -DQT_PLUGIN -DQT_HELP_LIB -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_SQL_LIB -DQT_NETWORK_LIB -DQT_CONCURRENT_LIB -DQT_CORE_LIB -I. -I../../../src -I../../../src -I../../libs -I/tmp/nix-build-qtcreator-4.4.0.drv-0/qt-creator-opensource-src-4.4.0/tools -I../../plugins -I. -I../../shared/help -I../../shared -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtHelp -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtPrintSupport -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtWidgets -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtGui -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtSql -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtNetwork -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtConcurrent -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtCore -I.moc/release-shared -isystem /nix/store/3bvjrixiqzsmfbrc3iqzm4jz1dry87gg-mesa-noglu-17.1.9-dev/include -I.uic -I/tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/mkspecs/linux-g++ -o .obj/release-shared/openpagesmodel.o openpagesmodel.cpp
In file included from /tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtCore/qglobal.h:45:0,                                
                 from /tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtGui/qtguiglobal.h:43,                               
                 from /tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtGui/qevent.h:43,                                    
                 from /tmp/nix-build-qtcreator-4.4.0.drv-0/__nix_qt5__/include/QtGui/QList:1,                                        
                 from openpagesmodel.h:28,                        
                 from openpagesmodel.cpp:26:                      
/nix/store/jljnzwnwg9gj60k82ckbhr2v5q08jcxz-gcc-6.4.0/include/c++/6.4.0/type_traits:2149:12: internal compiler error: Segmentation fault
     struct __strip_reference_wrapper<reference_wrapper<_Tp> >    
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~    
Please submit a full bug report, 
with preprocessed source if appropriate.                          
See <http://gcc.gnu.org/bugs.html> for instructions.              
make[3]: *** [Makefile:5455: .obj/release-shared/openpagesmodel.o] Error 1                                                           
make[3]: Leaving directory '/tmp/nix-build-qtcreator-4.4.0.drv-0/qt-creator-opensource-src-4.4.0/src/plugins/help'                   
make[2]: *** [Makefile:1587: sub-help-make_first] Error 2         
make[2]: Leaving directory '/tmp/nix-build-qtcreator-4.4.0.drv-0/qt-creator-opensource-src-4.4.0/src/plugins'                        
make[1]: *** [Makefile:400: sub-plugins-make_first-ordered] Error 2                                                                  
make[1]: Leaving directory '/tmp/nix-build-qtcreator-4.4.0.drv-0/qt-creator-opensource-src-4.4.0/src'                                
make: *** [Makefile:46: sub-src-make_first-ordered] Error 2       
builder for ‘/nix/store/7d2x8l858kiagnv0h16m841iq65js03a-qtcreator-4.4.0.drv’ failed with exit code 2                                
cannot build derivation ‘/nix/store/flxj4pj7wi4jlm7vxd1xdvf79mshdsc5-system-path.drv’: 1 dependencies couldn't be built              
cannot build derivation ‘/nix/store/d1kfbfk6l57axfbmrzi1jzkfhqbgfjaz-nixos-system-subi-18.03pre116347.272c0bf88c.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/d1kfbfk6l57axfbmrzi1jzkfhqbgfjaz-nixos-system-subi-18.03pre116347.272c0bf88c.drv’ failed
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

18.03pre116062.116c34a748 (Impala)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.15

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"18.03pre116347.272c0bf88c"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29767

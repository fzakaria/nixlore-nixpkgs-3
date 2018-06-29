From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lmms 1.2.0-rc4 fails to build
Date: Fri, 29 Jun 2018 14:12:30 +0000
Message-ID: <42773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42773
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

lmms 1.2.0-rc4 fails to build at the compile step with the following error message:
```
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp: In constructor 'EffectSelectDialog::EffectSelectDialog(QWidget*)':
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:127:34: error: invalid use of incomplete type 'class QHeaderView'
  ui->pluginList->verticalHeader()->setResizeMode(
                                  ^~
In file included from /nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/QTableView:1:0,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/include/RowTableView.h:28,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/build/src/ui_EffectSelectDialog.h:20,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:27:
/nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/qtableview.h:50:7: note: forward declaration of 'class QHeaderView'
 class QHeaderView;
       ^~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:124:23: error: invalid use of incomplete type 'class QHeaderView'
 #define setResizeMode setSectionResizeMode
                       ^
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:127:36: note: in expansion of macro 'setResizeMode'
  ui->pluginList->verticalHeader()->setResizeMode(
                                    ^~~~~~~~~~~~~
In file included from /nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/QTableView:1:0,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/include/RowTableView.h:28,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/build/src/ui_EffectSelectDialog.h:20,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:27:
/nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/qtableview.h:50:7: note: forward declaration of 'class QHeaderView'
 class QHeaderView;
       ^~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:128:20: error: incomplete type 'QHeaderView' used in nested name specifier
       QHeaderView::ResizeToContents );
                    ^~~~~~~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:129:34: error: invalid use of incomplete type 'class QHeaderView'
  ui->pluginList->verticalHeader()->hide();
                                  ^~
In file included from /nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/QTableView:1:0,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/include/RowTableView.h:28,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/build/src/ui_EffectSelectDialog.h:20,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:27:
/nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/qtableview.h:50:7: note: forward declaration of 'class QHeaderView'
 class QHeaderView;
       ^~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:129:36: error: invalid use of incomplete type 'class QHeaderView'
  ui->pluginList->verticalHeader()->hide();
                                    ^~~~
In file included from /nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/QTableView:1:0,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/include/RowTableView.h:28,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/build/src/ui_EffectSelectDialog.h:20,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:27:
/nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/qtableview.h:50:7: note: forward declaration of 'class QHeaderView'
 class QHeaderView;
       ^~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:130:36: error: invalid use of incomplete type 'class QHeaderView'
  ui->pluginList->horizontalHeader()->setResizeMode( 0,
                                    ^~
In file included from /nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/QTableView:1:0,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/include/RowTableView.h:28,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/build/src/ui_EffectSelectDialog.h:20,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:27:
/nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/qtableview.h:50:7: note: forward declaration of 'class QHeaderView'
 class QHeaderView;
       ^~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:124:23: error: invalid use of incomplete type 'class QHeaderView'
 #define setResizeMode setSectionResizeMode
                       ^
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:130:38: note: in expansion of macro 'setResizeMode'
  ui->pluginList->horizontalHeader()->setResizeMode( 0,
                                      ^~~~~~~~~~~~~
In file included from /nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/QTableView:1:0,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/include/RowTableView.h:28,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/build/src/ui_EffectSelectDialog.h:20,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:27:
/nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/qtableview.h:50:7: note: forward declaration of 'class QHeaderView'
 class QHeaderView;
       ^~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:131:21: error: incomplete type 'QHeaderView' used in nested name specifier
        QHeaderView::Stretch );
                     ^~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:132:36: error: invalid use of incomplete type 'class QHeaderView'
  ui->pluginList->horizontalHeader()->setResizeMode( 1,
                                    ^~
In file included from /nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/QTableView:1:0,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/include/RowTableView.h:28,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/build/src/ui_EffectSelectDialog.h:20,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:27:
/nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/qtableview.h:50:7: note: forward declaration of 'class QHeaderView'
 class QHeaderView;
       ^~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:124:23: error: invalid use of incomplete type 'class QHeaderView'
 #define setResizeMode setSectionResizeMode
                       ^
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:132:38: note: in expansion of macro 'setResizeMode'
  ui->pluginList->horizontalHeader()->setResizeMode( 1,
                                      ^~~~~~~~~~~~~
In file included from /nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/QTableView:1:0,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/include/RowTableView.h:28,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/build/src/ui_EffectSelectDialog.h:20,
                 from /tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:27:
/nix/store/ni5sy11fvw9yj5i8bihbvxprm2cy6d3q-qtbase-5.11.0-dev/include/QtWidgets/qtableview.h:50:7: note: forward declaration of 'class QHeaderView'
 class QHeaderView;
       ^~~~~~~~~~~
/tmp/nix-build-lmms-1.2.0-rc4.drv-0/source/src/gui/EffectSelectDialog.cpp:133:20: error: incomplete type 'QHeaderView' used in nested name specifier
       QHeaderView::ResizeToContents );
                    ^~~~~~~~~~~~~~~~
make[2]: *** [src/CMakeFiles/lmmsobjs.dir/build.make:1379: src/CMakeFiles/lmmsobjs.dir/gui/EffectSelectDialog.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:311: src/CMakeFiles/lmmsobjs.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/dsslmp62g8gkxvs0fkgzv9ajklcq2j4k-lmms-1.2.0-rc4.drv' failed with exit code 2
error: build of '/nix/store/dsslmp62g8gkxvs0fkgzv9ajklcq2j4k-lmms-1.2.0-rc4.drv' failed
```

### Steps to reproduce

run `nix-env -iA nixos.lmms`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.09pre144572.9720833743f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre143771.a8c71037e04, nixpkgs-18.09pre144572.9720833743f, unstable-small-18.09pre144572.9720833743f"`
 - channels(nek0): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42773

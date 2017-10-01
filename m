From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Sun, 01 Oct 2017 04:21:27 +0000
Message-ID: <29955.c333352461@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-333352461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a different error upon adding `vala` to `gnome_online_accounts`:
```
[48/96] Compiling Vala source ../deja-dup/widgets/ConfigBool.vala ../deja-dup/widgets/ConfigChoice.vala ../deja-dup/widgets/ConfigDelete.vala ../deja-dup/widgets/ConfigEntry.vala ../deja-dup/widgets/ConfigFolder.vala ../deja-dup/widgets/ConfigLabel.vala ../deja-dup/widgets/ConfigLabelBackupDate.vala ../deja-dup/widgets/ConfigLabelDescription.vala ../deja-dup/widgets/ConfigLabelLocation.vala ../deja-dup/widgets/ConfigList.vala ../deja-dup/widgets/ConfigLocation.vala ../deja-dup/widgets/ConfigLocationCustom.vala ../deja-dup/widgets/ConfigLocationFile.vala ../deja-dup/widgets/ConfigLocationGCS.vala ../deja-dup/widgets/ConfigLocationGoa.vala ../deja-dup/widgets/ConfigLocationOpenstack.vala ../deja-dup/widgets/ConfigLocationRackspace.vala ../deja-dup/widgets/ConfigLocationS3.vala ../deja-dup/widgets/ConfigLocationTable.vala ../deja-dup/widgets/ConfigLocationU1.vala ../deja-dup/widgets/ConfigLocationVolume.vala ../deja-dup/widgets/ConfigPeriod.vala ../deja-dup/widgets/ConfigWidget.vala ../deja-dup/widgets/WidgetUtils.vala libdeja/deja.vapi.
FAILED: deja-dup/widgets/widgets@sha/ConfigBool.c deja-dup/widgets/widgets@sha/ConfigChoice.c deja-dup/widgets/widgets@sha/ConfigDelete.c deja-dup/widgets/widgets@sha/ConfigEntry.c deja-dup/widgets/widgets@sha/ConfigFolder.c deja-dup/widgets/widgets@sha/ConfigLabel.c deja-dup/widgets/widgets@sha/ConfigLabelBackupDate.c deja-dup/widgets/widgets@sha/ConfigLabelDescription.c deja-dup/widgets/widgets@sha/ConfigLabelLocation.c deja-dup/widgets/widgets@sha/ConfigList.c deja-dup/widgets/widgets@sha/ConfigLocation.c deja-dup/widgets/widgets@sha/ConfigLocationCustom.c deja-dup/widgets/widgets@sha/ConfigLocationFile.c deja-dup/widgets/widgets@sha/ConfigLocationGCS.c deja-dup/widgets/widgets@sha/ConfigLocationGoa.c deja-dup/widgets/widgets@sha/ConfigLocationOpenstack.c deja-dup/widgets/widgets@sha/ConfigLocationRackspace.c deja-dup/widgets/widgets@sha/ConfigLocationS3.c deja-dup/widgets/widgets@sha/ConfigLocationTable.c deja-dup/widgets/widgets@sha/ConfigLocationU1.c deja-dup/widgets/widgets@sha/ConfigLocationVolume.c deja-dup/widgets/widgets@sha/ConfigPeriod.c deja-dup/widgets/widgets@sha/ConfigWidget.c deja-dup/widgets/widgets@sha/WidgetUtils.c deja-dup/widgets/widgets.h deja-dup/widgets/widgets.vapi 
valac -C --pkg libsecret-1 --pkg libpeas-1.0 --pkg gtk+-3.0 --pkg goa-backend-1.0 --pkg goa-1.0 -d deja-dup/widgets/widgets@sha --library=widgets -H deja-dup/widgets/widgets.h --vapi ../widgets.vapi --pkg=config --pkg=posix --target-glib=2.46 --vapidir /tmp/nix-build-deja-dup-36.1.drv-0/deja-dup-36.1/vapi --define=HAS_PACKAGEKIT --pkg=uriutils ../deja-dup/widgets/ConfigBool.vala ../deja-dup/widgets/ConfigChoice.vala ../deja-dup/widgets/ConfigDelete.vala ../deja-dup/widgets/ConfigEntry.vala ../deja-dup/widgets/ConfigFolder.vala ../deja-dup/widgets/ConfigLabel.vala ../deja-dup/widgets/ConfigLabelBackupDate.vala ../deja-dup/widgets/ConfigLabelDescription.vala ../deja-dup/widgets/ConfigLabelLocation.vala ../deja-dup/widgets/ConfigList.vala ../deja-dup/widgets/ConfigLocation.vala ../deja-dup/widgets/ConfigLocationCustom.vala ../deja-dup/widgets/ConfigLocationFile.vala ../deja-dup/widgets/ConfigLocationGCS.vala ../deja-dup/widgets/ConfigLocationGoa.vala ../deja-dup/widgets/ConfigLocationOpenstack.vala ../deja-dup/widgets/ConfigLocationRackspace.vala ../deja-dup/widgets/ConfigLocationS3.vala ../deja-dup/widgets/ConfigLocationTable.vala ../deja-dup/widgets/ConfigLocationU1.vala ../deja-dup/widgets/ConfigLocationVolume.vala ../deja-dup/widgets/ConfigPeriod.vala ../deja-dup/widgets/ConfigWidget.vala ../deja-dup/widgets/WidgetUtils.vala libdeja/deja.vapi
../deja-dup/widgets/ConfigList.vala:336.39-336.46: error: Argument 1: Cannot pass ref argument to non-reference parameter
      (model as Gtk.ListStore).remove(ref iter);
                                      ^^^^^^^^
../deja-dup/widgets/ConfigLocation.vala:183.29-183.36: error: Argument 1: Cannot pass ref argument to non-reference parameter
        loop = store.remove(ref iter);
                            ^^^^^^^^
../deja-dup/widgets/ConfigLocation.vala:333.10-333.37: error: The name `is_removable' does not exist in the context of `GLib.Drive'
    if (!vol.get_drive().is_removable())
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
../deja-dup/widgets/ConfigLocation.vala:477.18-477.25: error: Argument 1: Cannot pass ref argument to non-reference parameter
    store.remove(ref iter);
                 ^^^^^^^^
../deja-dup/widgets/ConfigLocation.vala:482.22-482.33: error: Argument 1: Cannot pass ref argument to non-reference parameter
        store.remove(ref sep_iter);
                     ^^^^^^^^^^^^
../deja-dup/widgets/WidgetUtils.vala:27.5-27.26: error: The name `show_uri_on_window' does not exist in the context of `Gtk'
    Gtk.show_uri_on_window(parent, link, Gtk.get_current_event_time());
    ^^^^^^^^^^^^^^^^^^^^^^
Compilation failed: 6 error(s), 0 warning(s)
```
Full log
```
building path(s) ‘/nix/store/ggrmg4b8zw1wyx3c6pr2wv75i54cx7lx-deja-dup-36.1’
unpacking sources
unpacking source archive /nix/store/dag1g70clc813fdr9ydy5pxl5m89kwjq-deja-dup-36.1.tar.xz
source root is deja-dup-36.1
setting SOURCE_DATE_EPOCH to timestamp 1505410648 of file deja-dup-36.1/vapi/uriutils.vapi
patching sources
configuring
meson flags: --buildtype=release --prefix=/nix/store/ggrmg4b8zw1wyx3c6pr2wv75i54cx7lx-deja-dup-36.1  
Warning: You are using 'ANSI_X3.4-1968' which is not a a Unicode-compatible locale.
You might see errors if you use UTF-8 strings as filenames, as strings, or as file contents.
Please switch to a UTF-8 locale for your platform.
The Meson build system
Version: 0.42.1
Source dir: /tmp/nix-build-deja-dup-36.1.drv-0/deja-dup-36.1
Build dir: /tmp/nix-build-deja-dup-36.1.drv-0/deja-dup-36.1/build
Build type: native build
Project name: deja-dup
Native C compiler: gcc (gcc 6.4.0)
Native Vala compiler: valac (valac 0.32.1)
Build machine cpu family: x86_64
Build machine cpu: x86_64
Found pkg-config: /nix/store/15axh70yqanvivgi69ns8sx7cjydqdx3-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Native dependency gio-2.0 found: YES 2.52.3
Native dependency gio-unix-2.0 found: YES 2.52.3
Native dependency goa-1.0 found: YES 3.24.2
Native dependency goa-backend-1.0 found: YES 3.24.2
Native dependency gtk+-3.0 found: YES 3.22.21
Native dependency libnautilus-extension found: YES 3.24.2.1
Native dependency packagekit-glib2 found: YES 1.1.3
Native dependency libpeas-1.0 found: YES 1.18.0
Native dependency libsecret-1 found: YES 0.18.5
Program appstream-util found: YES (/nix/store/harpnkc21dy1ih95dp78kqaqsfp4lybj-appstream-glib-0.7.2/bin/appstream-util)
Program dbus-run-session found: YES (/nix/store/z83b691ds9a2k2q4mizf7sir94skwy9p-dbus-1.10.22/bin/dbus-run-session)
Program desktop-file-validate found: YES (/nix/store/rg3qilg22qcash4is90731ps97rl06zh-desktop-file-utils-0.22/bin/desktop-file-validate)
Program glib-compile-schemas found: YES (/nix/store/d5flmrbip1spk23ybq3kv7rjm98x28dd-glib-2.52.3-dev/bin/glib-compile-schemas)
Program msgfmt found: YES (/nix/store/wx061qkgvapwy001hhf3nznchkxr079c-gettext-0.19.8/bin/msgfmt)
Configuring org.gnome.DejaDup.service using configuration
Configuring org.gnome.DejaDup.Monitor.desktop using configuration
Configuring org.gnome.DejaDup.vars.appdata.xml.in using configuration
Configuring org.gnome.DejaDup.policy using configuration
Native dependency glib-2.0 found: YES 2.52.3
Message: You may need to recompile your gsettings schemas or regenerate
         your icon cache after installation.
Configuring duplicity.plugin using configuration
Program ./validate-linguas found: YES (/tmp/nix-build-deja-dup-36.1.drv-0/deja-dup-36.1/deja-dup/help/./validate-linguas)
Program ./validate-linguas found: YES (/tmp/nix-build-deja-dup-36.1.drv-0/deja-dup-36.1/po/./validate-linguas)
Build targets in project: 21
building
build flags: ''
[1/96] Generating resources_h with a custom command.
XMLLINT not set and xmllint not found in path; skipping xml preprocessing.
[2/96] Generating resources_c with a custom command.
XMLLINT not set and xmllint not found in path; skipping xml preprocessing.
[3/96] Compiling Vala source /tmp/nix-build-deja-dup-36.1.drv-0/deja-dup-36.1/libdeja/DirHandling.vala.
[4/96] Compiling C object 'deja-dup/nautilus/dirhandling@sta/deja-dup_nautilus_dirhandling@sta_DirHandling.c.o'.
[5/96] Linking static target deja-dup/nautilus/libdirhandling.a.
[6/96] Generating org.gnome.DejaDup.appdata.xml with a custom command.
[7/96] Generating org.gnome.DejaDup.desktop with a custom command.
[8/96] Compiling C object 'deja-dup/nautilus/deja-dup@sha/NautilusExtension.c.o'.
[9/96] Compiling Vala source ../libdeja/Backend.vala ../libdeja/BackendAuto.vala ../libdeja/BackendDrive.vala ../libdeja/BackendFile.vala ../libdeja/BackendGCS.vala ../libdeja/BackendGOA.vala ../libdeja/BackendLocal.vala ../libdeja/BackendOpenstack.vala ../libdeja/BackendRackspace.vala ../libdeja/BackendRemote.vala ../libdeja/BackendS3.vala ../libdeja/BackendU1.vala ../libdeja/CommonUtils.vala ../libdeja/DirHandling.vala ../libdeja/FilteredSettings.vala ../libdeja/Network.vala ../libdeja/Operation.vala ../libdeja/OperationBackup.vala ../libdeja/OperationFiles.vala ../libdeja/OperationRestore.vala ../libdeja/OperationStatus.vala ../libdeja/OperationVerify.vala ../libdeja/RecursiveDelete.vala ../libdeja/RecursiveMove.vala ../libdeja/RecursiveOp.vala ../libdeja/ToolPlugin.vala.
[10/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_Backend.c.o'.
[11/96] Linking target deja-dup/nautilus/libdeja-dup.so.
[12/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendRackspace.c.o'.
[13/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendGCS.c.o'.
[14/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendOpenstack.c.o'.
[15/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendFile.c.o'.
[16/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendAuto.c.o'.
[17/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendDrive.c.o'.
[18/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendGOA.c.o'.
[19/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendRemote.c.o'.
[20/96] Compiling Vala source ../libdeja/tools/duplicity/DuplicityInstance.vala ../libdeja/tools/duplicity/DuplicityJob.vala ../libdeja/tools/duplicity/DuplicityPlugin.vala libdeja/deja.vapi.
[21/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendS3.c.o'.
[22/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendLocal.c.o'.
[23/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_BackendU1.c.o'.
[24/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_DirHandling.c.o'.
[25/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_CommonUtils.c.o'.
[26/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_OperationBackup.c.o'.
[27/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_RecursiveDelete.c.o'.
[28/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_FilteredSettings.c.o'.
[29/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_OperationFiles.c.o'.
[30/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_RecursiveMove.c.o'.
[31/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_RecursiveOp.c.o'.
[32/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_Network.c.o'.
[33/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_OperationStatus.c.o'.
[34/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_OperationRestore.c.o'.
[35/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_OperationVerify.c.o'.
[36/96] Compiling C object 'libdeja/deja@sha/uriutils.c.o'.
[37/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_ToolPlugin.c.o'.
[38/96] Compiling Vala source ../libdeja/tests/unit/network.vala libdeja/deja.vapi.
[39/96] Compiling Vala source ../libdeja/tests/unit/unit-tests.vala libdeja/deja.vapi.
[40/96] Compiling Vala source ../libdeja/tests/runner.vala libdeja/deja.vapi.
[41/96] Compiling C object 'libdeja/deja@sha/libdeja_deja@sha_Operation.c.o'.
[42/96] Compiling C object 'libdeja/tools/duplicity/duplicity@sha/libdeja_tools_duplicity_duplicity@sha_DuplicityPlugin.c.o'.
[43/96] Compiling C object 'libdeja/tests/unit/network-test@exe/libdeja_tests_unit_network-test@exe_network.c.o'.
[44/96] Compiling C object 'libdeja/tools/duplicity/duplicity@sha/libdeja_tools_duplicity_duplicity@sha_DuplicityInstance.c.o'.
[45/96] Compiling C object 'libdeja/tests/unit/unit-tests@exe/libdeja_tests_unit_unit-tests@exe_unit-tests.c.o'.
[46/96] Compiling Vala source ../deja-dup/monitor/monitor.vala libdeja/deja.vapi.
[47/96] Linking target libdeja/libdeja.so.
[48/96] Compiling Vala source ../deja-dup/widgets/ConfigBool.vala ../deja-dup/widgets/ConfigChoice.vala ../deja-dup/widgets/ConfigDelete.vala ../deja-dup/widgets/ConfigEntry.vala ../deja-dup/widgets/ConfigFolder.vala ../deja-dup/widgets/ConfigLabel.vala ../deja-dup/widgets/ConfigLabelBackupDate.vala ../deja-dup/widgets/ConfigLabelDescription.vala ../deja-dup/widgets/ConfigLabelLocation.vala ../deja-dup/widgets/ConfigList.vala ../deja-dup/widgets/ConfigLocation.vala ../deja-dup/widgets/ConfigLocationCustom.vala ../deja-dup/widgets/ConfigLocationFile.vala ../deja-dup/widgets/ConfigLocationGCS.vala ../deja-dup/widgets/ConfigLocationGoa.vala ../deja-dup/widgets/ConfigLocationOpenstack.vala ../deja-dup/widgets/ConfigLocationRackspace.vala ../deja-dup/widgets/ConfigLocationS3.vala ../deja-dup/widgets/ConfigLocationTable.vala ../deja-dup/widgets/ConfigLocationU1.vala ../deja-dup/widgets/ConfigLocationVolume.vala ../deja-dup/widgets/ConfigPeriod.vala ../deja-dup/widgets/ConfigWidget.vala ../deja-dup/widgets/WidgetUtils.vala libdeja/deja.vapi.
FAILED: deja-dup/widgets/widgets@sha/ConfigBool.c deja-dup/widgets/widgets@sha/ConfigChoice.c deja-dup/widgets/widgets@sha/ConfigDelete.c deja-dup/widgets/widgets@sha/ConfigEntry.c deja-dup/widgets/widgets@sha/ConfigFolder.c deja-dup/widgets/widgets@sha/ConfigLabel.c deja-dup/widgets/widgets@sha/ConfigLabelBackupDate.c deja-dup/widgets/widgets@sha/ConfigLabelDescription.c deja-dup/widgets/widgets@sha/ConfigLabelLocation.c deja-dup/widgets/widgets@sha/ConfigList.c deja-dup/widgets/widgets@sha/ConfigLocation.c deja-dup/widgets/widgets@sha/ConfigLocationCustom.c deja-dup/widgets/widgets@sha/ConfigLocationFile.c deja-dup/widgets/widgets@sha/ConfigLocationGCS.c deja-dup/widgets/widgets@sha/ConfigLocationGoa.c deja-dup/widgets/widgets@sha/ConfigLocationOpenstack.c deja-dup/widgets/widgets@sha/ConfigLocationRackspace.c deja-dup/widgets/widgets@sha/ConfigLocationS3.c deja-dup/widgets/widgets@sha/ConfigLocationTable.c deja-dup/widgets/widgets@sha/ConfigLocationU1.c deja-dup/widgets/widgets@sha/ConfigLocationVolume.c deja-dup/widgets/widgets@sha/ConfigPeriod.c deja-dup/widgets/widgets@sha/ConfigWidget.c deja-dup/widgets/widgets@sha/WidgetUtils.c deja-dup/widgets/widgets.h deja-dup/widgets/widgets.vapi 
valac -C --pkg libsecret-1 --pkg libpeas-1.0 --pkg gtk+-3.0 --pkg goa-backend-1.0 --pkg goa-1.0 -d deja-dup/widgets/widgets@sha --library=widgets -H deja-dup/widgets/widgets.h --vapi ../widgets.vapi --pkg=config --pkg=posix --target-glib=2.46 --vapidir /tmp/nix-build-deja-dup-36.1.drv-0/deja-dup-36.1/vapi --define=HAS_PACKAGEKIT --pkg=uriutils ../deja-dup/widgets/ConfigBool.vala ../deja-dup/widgets/ConfigChoice.vala ../deja-dup/widgets/ConfigDelete.vala ../deja-dup/widgets/ConfigEntry.vala ../deja-dup/widgets/ConfigFolder.vala ../deja-dup/widgets/ConfigLabel.vala ../deja-dup/widgets/ConfigLabelBackupDate.vala ../deja-dup/widgets/ConfigLabelDescription.vala ../deja-dup/widgets/ConfigLabelLocation.vala ../deja-dup/widgets/ConfigList.vala ../deja-dup/widgets/ConfigLocation.vala ../deja-dup/widgets/ConfigLocationCustom.vala ../deja-dup/widgets/ConfigLocationFile.vala ../deja-dup/widgets/ConfigLocationGCS.vala ../deja-dup/widgets/ConfigLocationGoa.vala ../deja-dup/widgets/ConfigLocationOpenstack.vala ../deja-dup/widgets/ConfigLocationRackspace.vala ../deja-dup/widgets/ConfigLocationS3.vala ../deja-dup/widgets/ConfigLocationTable.vala ../deja-dup/widgets/ConfigLocationU1.vala ../deja-dup/widgets/ConfigLocationVolume.vala ../deja-dup/widgets/ConfigPeriod.vala ../deja-dup/widgets/ConfigWidget.vala ../deja-dup/widgets/WidgetUtils.vala libdeja/deja.vapi
../deja-dup/widgets/ConfigList.vala:336.39-336.46: error: Argument 1: Cannot pass ref argument to non-reference parameter
      (model as Gtk.ListStore).remove(ref iter);
                                      ^^^^^^^^
../deja-dup/widgets/ConfigLocation.vala:183.29-183.36: error: Argument 1: Cannot pass ref argument to non-reference parameter
        loop = store.remove(ref iter);
                            ^^^^^^^^
../deja-dup/widgets/ConfigLocation.vala:333.10-333.37: error: The name `is_removable' does not exist in the context of `GLib.Drive'
    if (!vol.get_drive().is_removable())
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
../deja-dup/widgets/ConfigLocation.vala:477.18-477.25: error: Argument 1: Cannot pass ref argument to non-reference parameter
    store.remove(ref iter);
                 ^^^^^^^^
../deja-dup/widgets/ConfigLocation.vala:482.22-482.33: error: Argument 1: Cannot pass ref argument to non-reference parameter
        store.remove(ref sep_iter);
                     ^^^^^^^^^^^^
../deja-dup/widgets/WidgetUtils.vala:27.5-27.26: error: The name `show_uri_on_window' does not exist in the context of `Gtk'
    Gtk.show_uri_on_window(parent, link, Gtk.get_current_event_time());
    ^^^^^^^^^^^^^^^^^^^^^^
Compilation failed: 6 error(s), 0 warning(s)
[49/96] Generating symbol file 'libdeja/deja@sha/libdeja/libdeja.so.symbols'.
Warning: You are using 'ANSI_X3.4-1968' which is not a a Unicode-compatible locale.
You might see errors if you use UTF-8 strings as filenames, as strings, or as file contents.
Please switch to a UTF-8 locale for your platform.
[50/96] Compiling C object 'libdeja/tests/test-runner@exe/libdeja_tests_test-runner@exe_runner.c.o'.
[51/96] Compiling C object 'deja-dup/monitor/deja-dup-monitor@exe/deja-dup_monitor_deja-dup-monitor@exe_monitor.c.o'.
[52/96] Compiling C object 'libdeja/tools/duplicity/duplicity@sha/libdeja_tools_duplicity_duplicity@sha_DuplicityJob.c.o'.
ninja: build stopped: subcommand failed.
note: keeping build directory ‘/tmp/nix-build-deja-dup-36.1.drv-2’
builder for ‘/nix/store/lzjhj46c6hmp4jwg3viw6rcsxz4zc5rv-deja-dup-36.1.drv’ failed with exit code 1
error: build of ‘/nix/store/lzjhj46c6hmp4jwg3viw6rcsxz4zc5rv-deja-dup-36.1.drv’ failed
```

From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toggl: init at 7.4.45
Date: Sat, 10 Jun 2017 22:52:14 +0000
Message-ID: <26510.c307594785@nixpkgs.nixlore.dev>
In-Reply-To: <26510@nixpkgs.nixlore.dev>
References: <26510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26510#issuecomment-307594785
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not compile, I'm not sure what's missing. Maybe somebody with qt exp could take a look?
```
ry.so.1 -o libTogglDesktopLibrary.so.1.0.0 base_model.o batch_update_result.o client.o idle.o analytics.o help_article.o autotracker.o urls.o migrations.o context.o custom_error_handler.o database.o feedback.o formatter.o get_focused_window_linux.o error.o gui.o netconf.o https_client.o jsoncpp.o toggl_api.o toggl_api_private.o model_change.o obm_action.o project.o proxy.o related_data.o settings.o tag.o task.o timeline_event.o time_entry.o timeline_uploader.o user.o websocket_client.o window_change_recorder.o workspace.o lapi.o lauxlib.o lbaselib.o lbitlib.o lcode.o lcorolib.o lctype.o ldblib.o ldebug.o ldo.o ldump.o lfunc.o lgc.o linit.o liolib.o llex.o lmathlib.o lmem.o loadlib.o lobject.o lopcodes.o loslib.o lparser.o lstate.o lstring.o lstrlib.o ltable.o ltablib.o ltm.o luac.o lundump.o lutf8lib.o lvm.o lzio.o  -L/nix/store/078ajpm0m555xpm6hvjddb1mppn1yfv7-mesa-noglu-17.1.1/lib -L/tmp/nix-build-toggl.drv-0/toggldesktop-v7.4.45-src/src/lib/linux/TogglDesktopLibrary/ -L/tmp/nix-build-toggl.drv-0/toggldesktop-v7.4.45-src/src/lib/linux/TogglDesktopLibrary/../../../../third_party/poco/lib/Linux/x86_64 -lPocoDataSQLite -lPocoData -lPocoNet -lPocoNetSSL -lPocoCrypto -lPocoUtil -lPocoXML -lPocoFoundation -L/tmp/nix-build-toggl.drv-0/toggldesktop-v7.4.45-src/src/lib/linux/TogglDesktopLibrary/../../../../third_party/openssl -lssl -lcrypto -lX11 -L/tmp/nix-build-toggl.drv-0/__nix_qt5__/lib -lQt5Gui -lQt5Core -lGL -lpthread  
loslib.o: In function `os_tmpname':
loslib.c:(.text+0x29d): warning: the use of `tmpnam' is dangerous, better use `mkstemp'
ln -s libTogglDesktopLibrary.so.1.0.0 libTogglDesktopLibrary.so
ln -s libTogglDesktopLibrary.so.1.0.0 libTogglDesktopLibrary.so.1
ln -s libTogglDesktopLibrary.so.1.0.0 libTogglDesktopLibrary.so.1.0
rm -f build/release/libTogglDesktopLibrary.so.1.0.0
mv -f libTogglDesktopLibrary.so.1.0.0  build/release/ 
rm -f build/release/libTogglDesktopLibrary.so
rm -f build/release/libTogglDesktopLibrary.so.1
rm -f build/release/libTogglDesktopLibrary.so.1.0
mv -f libTogglDesktopLibrary.so build/release/ 
mv -f libTogglDesktopLibrary.so.1 build/release/ 
mv -f libTogglDesktopLibrary.so.1.0 build/release/ 
make[1]: Leaving directory '/tmp/nix-build-toggl.drv-0/toggldesktop-v7.4.45-src/src/lib/linux/TogglDesktopLibrary'
cp: cannot stat 'third_party/openssl/*so*': No such file or directory
make: *** [Makefile:247: lib] Error 1
builder for ‘/nix/store/lnns2hnp5ykfa50mrama5zcqqpnqgf7g-toggl.drv’ failed with exit code 2
error: build of ‘/nix/store/lnns2hnp5ykfa50mrama5zcqqpnqgf7g-toggl.drv’ failed

```

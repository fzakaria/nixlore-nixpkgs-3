From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive crashes on startup
Date: Sun, 06 Dec 2015 19:35:48 +0000
Message-ID: <10857.c162340106@nixpkgs.nixlore.dev>
In-Reply-To: <10857@nixpkgs.nixlore.dev>
References: <10857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10857#issuecomment-162340106
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinvahi have you solved it with the workaround in the linked issue?

i have the same issue on elementary OS Freya (based on Ubuntu 14.04 LTS).

i copied the systems libGL.so and patched it, but no difference. openarena works that way.

```
# apt-get install libgl1-mesa-dev
$ cp /usr/lib/x86_64-linux-gnu/mesa/libGL.so.1.2.0 ~/.nix_libs/
$ patchelf --set-rpath /lib:/usr/lib:/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu ~/.nix_libs/libGL.so.1.2.0
$ LD_LIBRARY_PATH=~/.nix_libs kdenlive
...
QFSFileEngine::open: No file name specified
ui/ui_standards.rc not found in ("/home/davidak/.config", "/etc/xdg/xdg-pantheon", "/etc/xdg")
cannot find .rc file "kdenliveui.rc" for component "kdenlive"
Segmentation fault (Speicherabzug geschrieben)

$ LD_LIBRARY_PATH=~/.nix_libs strace kdenlive 2>&1 | less -S
...
stat("/usr/share/icons/hicolor/scalable/stock/object/kde.png", 0x7fff408d9460) = -1 ENOENT (No such file or directory)
stat("/usr/share/icons/hicolor/scalable/stock/table/kde.png", 0x7fff408d9460) = -1 ENOENT (No such file or directory)
stat("/usr/share/icons/hicolor/scalable/stock/text/kde.png", 0x7fff408d9460) = -1 ENOENT (No such file or directory)
stat("/home/davidak/.config/ui/ui_standards.rc", 0x7fff408d97e0) = -1 ENOENT (No such file or directory)
stat("/etc/xdg/xdg-pantheon/ui/ui_standards.rc", 0x7fff408d97e0) = -1 ENOENT (No such file or directory)
stat("/etc/xdg/ui/ui_standards.rc", 0x7fff408d97e0) = -1 ENOENT (No such file or directory)
write(2, "ui/ui_standards.rc not found in "..., 95ui/ui_standards.rc not found in ("/home/davidak/.config", "/etc/xdg/xdg-pantheon", "/etc/xdg")
) = 95
stat("/home/davidak/.local/share/kxmlgui5/kdenlive/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/share/pantheon/kxmlgui5/kdenlive/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/local/share/kxmlgui5/kdenlive/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/share/kxmlgui5/kdenlive/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/home/davidak/.local/share/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/share/pantheon/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/local/share/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/share/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/home/davidak/.local/share/kdenlive/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/share/pantheon/kdenlive/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/local/share/kdenlive/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
stat("/usr/share/kdenlive/kdenliveui.rc", 0x7fff408d9760) = -1 ENOENT (No such file or directory)
write(2, "cannot find .rc file \"kdenliveui"..., 62cannot find .rc file "kdenliveui.rc" for component "kdenlive"
) = 62
poll([{fd=3, events=POLLIN|POLLOUT}], 1, 4294967295) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{"\4\0\2\0\340\0\340\2\4\0\2\0\335\0\340\2", 16}], 1) = 16
poll([{fd=3, events=POLLIN|POLLOUT}], 1, 4294967295) = 1 ([{fd=3, revents=POLLIN|POLLOUT}])
recvmsg(3, {msg_name(0)=NULL, msg_iov(1)=[{"\34\0\367\10\335\0\340\2\312\1\0\0\212\21M\0\1\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 4096}], msg_controllen=0, msg_flags=0}, 0) = 544
futex(0x14f45c4, FUTEX_WAKE_OP_PRIVATE, 1, 1, 0x14f45c0, {FUTEX_OP_SET, 0, FUTEX_OP_CMP_GT, 1}) = 1
writev(3, [{"N\0\4\0\337\0\340\2\6\0\340\2\17\2\0\0\1\30\v\0\343\0\340\2\6\0\340\2\0\0\0\0"..., 60}, {NULL, 0}, {"", 0}], 3) = 60
futex(0x14f4598, FUTEX_WAKE_PRIVATE, 1) = 1
poll([{fd=3, events=POLLIN|POLLOUT}], 1, 4294967295) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{"\2\0\7\0\343\0\340\2\1\16\0\0\0\0\0\0\0\0\0\0\0\0\0\0\177\240b\0\22\0\30\0"..., 400}], 1) = 400
poll([{fd=3, events=POLLIN|POLLOUT}], 1, 4294967295) = 1 ([{fd=3, revents=POLLIN|POLLOUT}])
writev(3, [{"\203.\7\0\343\0\340\2\2\0\340\2\10\0\1\0`\0\0\0\4\0\1\0`\0\0\0\203.\5\0"..., 48}, {NULL, 0}, {"", 0}], 3) = 48
poll([{fd=3, events=POLLIN|POLLOUT}], 1, 4294967295) = 1 ([{fd=3, revents=POLLIN|POLLOUT}])
writev(3, [{"\2\0\5\0\343\0\340\2\0\n\0\0\0\0\0\0\177\240b\0\22\0\7\0\343\0\340\2F\1\0\0"..., 116}], 1) = 116
futex(0x14f4598, FUTEX_WAKE_PRIVATE, 1) = 1
futex(0x7fff408d9074, FUTEX_WAIT_PRIVATE, 1, NULL) = 0
futex(0x14f4598, FUTEX_WAKE_PRIVATE, 1) = 0
poll([{fd=3, events=POLLIN|POLLOUT}], 1, 4294967295) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{"\22\0\17\0\343\0\340\2#\0\0\0#\0\0\0 \0\0\0\t\0\0\0\3\0\0\0\1\0\0\0"..., 92}], 1) = 92
poll([{fd=3, events=POLLIN|POLLOUT}], 1, 4294967295) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{"+.\1\0", 4}, {NULL, 0}, {"", 0}], 3) = 4
futex(0x14f45c4, FUTEX_WAKE_OP_PRIVATE, 1, 1, 0x14f45c0, {FUTEX_OP_SET, 0, FUTEX_OP_CMP_GT, 1}) = 1
futex(0x14f4598, FUTEX_WAKE_PRIVATE, 1) = 1
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
getcwd("/home/davidak", 4098)           = 14
getcwd("/home/davidak", 4098)           = 14
getcwd("/home/davidak", 4098)           = 14
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
poll([{fd=3, events=POLLIN|POLLOUT}], 1, 4294967295) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{"\22\0\7\0\343\0\340\2l\1\0\0\4\0\0\0 \0\0\0\1\0\0\0\5\0\0\0\22\0\30\0"..., 240}], 1) = 240
write(5, "\1\0\0\0\0\0\0\0", 8)         = 8
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x8} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault (Speicherabzug geschrieben)
```

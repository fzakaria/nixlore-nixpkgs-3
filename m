From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox GUI unresponsive
Date: Wed, 24 Oct 2018 15:59:48 +0000
Message-ID: <49039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49039
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am not sure why but for the past 6 months, firefox sometimes doesn't work. aka the GUI launches, I can type an url but it won't load the url or I can create a tab via the + button, but can't click on the tab itself to switch to it. Or I can click on the menu but it won't open any window ("preferences" for instance)  Basically nothing can be done and I have to exit firefox.
Sometimes I would reboot and firefox would work again. I try with a pristine profile, even removed my ~/.mozilla folder to no avail.
Thus I don't think it's my config.
I didn't want to post an issue as I couldn't find any other issue with a similar problem and tried to use qutebrowser instead but for some surf sessions, I really need firefox.

Here is a log of a session where the GUI was not responsive. There are multiple warnings/errors but even when it works, there are some warnings too so I am not sure what to make of it. Hopefuly someone else can. Just knowing others have the same issue would be nice for my sanity.
```
$ firefox
(firefox:20913): Gtk-WARNING **: 22:18:34.852: Theme parsing error: <data>:1:34: Expected ')' in color definition

(firefox:20913): Gtk-WARNING **: 22:18:34.852: Theme parsing error: <data>:1:77: Expected ')' in color definition

(firefox:20913): GLib-GIO-CRITICAL **: 22:18:34.902: g_dbus_proxy_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed

(firefox:20913): GLib-GIO-CRITICAL **: 22:18:34.902: g_dbus_proxy_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed

(firefox:20913): GLib-GIO-CRITICAL **: 22:18:34.902: g_dbus_proxy_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed

(firefox:20913): GLib-GIO-CRITICAL **: 22:18:34.903: g_dbus_proxy_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed

(firefox:20913): GLib-GIO-CRITICAL **: 22:18:34.903: g_dbus_proxy_new: assertion 'G_IS_DBUS_CONNECTION (connection)' failed

(/nix/store/1w135hy8rglnzhaa382vdm7yfjzzq165-firefox-unwrapped-62.0.3/lib/firefox/firefox:20972): Gtk-WARNING **: 22:18:35.241: cannot open display: :0
[Parent 20913, Gecko_IOThread] WARNING: pipe error: Broken pipe: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 726
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: pipe error (50): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[Parent 20913, Gecko_IOThread] WARNING: pipe error (52): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[Parent 20913, Gecko_IOThread] WARNING: pipe error (54): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[Parent 20913, Gecko_IOThread] WARNING: pipe error (55): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353
[Parent 20913, Gecko_IOThread] WARNING: pipe error (61): Connection reset by peer: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 353

###!!! [Parent][MessageChannel] Error: (msgtype=0x170061,name=PBrowser::Msg_UpdateDimensions) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x170080,name=PBrowser::Msg_Destroy) Channel error: cannot send/recv

JavaScript error: chrome://global/content/bindings/remote-browser.xml, line 233: TypeError: this.frameLoader.tabParent is null

(/nix/store/1w135hy8rglnzhaa382vdm7yfjzzq165-firefox-unwrapped-62.0.3/lib/firefox/firefox:21043): Gtk-WARNING **: 22:18:36.230: cannot open display: :0
[Parent 20913, Gecko_IOThread] WARNING: pipe error: Broken pipe: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 726
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-62.0.3/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22
[Parent 20913, Gecko_IOThread] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /build/firefox-6
```
### Steps to reproduce
I don't know why sometimes it's responsive while sometimes not. I just start it, then I can't do anything.

I run i3 as a WM and i3 is started by home-manager.

## Technical details

nixos-unstable for the past months with the same effect.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49039

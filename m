From: "janisz" <janisz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google Chrome 56 crash after on start (core dumped)
Date: Wed, 08 Mar 2017 10:48:17 +0000
Message-ID: <23632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23632
X-GitHub-Login: janisz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Google Chrome 56 crash after start.

### Steps to reproduce
```
$ nix-channel --update
$ nix-env -i google-chrome-56.0.2924.87
$ /nix/store/90bvyw9imix3xdm2cbik702j4qm2drfa-google-chrome-56.0.2924.87/share/google/chrome/google-chrome

Gtk-Message: Failed to load module "canberra-gtk-module"
Fontconfig warning: line 142: blank doesn't take any effect anymore. please remove it from your fonts.conf
[14810:14810:0308/114522.274085:ERROR:gconf_listener.cc(117)] Error with gconf key '/apps/metacity/general': Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Method "GetIOR" with signature "" on interface "org.gnome.GConf" doesn't exist
)
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[14810:14840:0308/114522.440420:ERROR:nss_util.cc(808)] After loading Root Certs, loaded==false: NSS error code: -8018
--2017-03-08 11:45:22--  https://clients2.google.com/cr/report
Resolving clients2.google.com (clients2.google.com)... 216.58.214.238, 2a00:1450:400d:803::200e
Connecting to clients2.google.com (clients2.google.com)|216.58.214.238|:443... connected.
HTTP request sent, awaiting response... libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
200 OK
Length: unspecified [text/html]
Saving to: `/dev/fd/3'

     0K 
 Crash dump id:  c090746480000000 
                                                    2.45M=0s

2017-03-08 11:45:23 (2.45 MB/s) - `/dev/fd/3' saved [16]

[14857:14857:0308/114523.781864:ERROR:broker_posix.cc(41)] Invalid node channel message
[1]    14810 illegal hardware instruction (core dumped)  
```


## Technical details

* System:

```shell
➜  ~ lsb_release -a
No LSB modules are available.
Distributor ID:	Ubuntu
Description:	Ubuntu 12.04.5 LTS
Release:	12.04
Codename:	precise
```
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `"17.09pre102922.22c2651"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23632

From: "abangser" <abangser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Desktop entry won't open bluejeans
Date: Fri, 01 May 2020 20:20:57 +0000
Message-ID: <86499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86499
X-GitHub-Login: abangser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing [Bluejeans app](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/instant-messengers/bluejeans) I am unable to use the home icon to open the app, and when running via command line it never fully loads.

**To Reproduce**
Steps to reproduce the behavior:

##### Setup details

I am running NixOS:
```bash
# cat /etc/os-release
NAME=NixOS
ID=nixos
VERSION="20.09pre221706.b61999e4ad6 (Nightingale)"
VERSION_CODENAME=nightingale
VERSION_ID="20.09pre221706.b61999e4ad6"
PRETTY_NAME="NixOS 20.09 (Nightingale)"
```

##### Installing
And installing via the (trimmed down) nix config below:

```nix
{ config, pkgs, lib, ... }:

with lib;
with builtins;

let
  home-manager = builtins.fetchTarball https://github.com/rycee/home-manager/archive/master.tar.gz;

in
{

  imports = [
    ./hardware-configuration.nix

    "${home-manager}/nixos"
  ];

  config = {
    environment.systemPackages = with pkgs; [
      bluejeans
    ];
  };
}
```

##### Launching the app via start menu shortcut

After building / switching to this config I see the logo appear in the start menu with the following desktop entry file:
```bash
# cat /nix/store/xxxxxxxxxxxxxxxxxxx-bluejeans-2.1.0/share/applications/bluejeans-v2.desktop
[Desktop Entry]
Name=BlueJeans
Comment=BlueJeans Desktop App
Exec="/opt/BlueJeans/bluejeans-v2" %U
Terminal=false
Type=Application
Icon=bluejeans-v2
StartupWMClass=BlueJeans
MimeType=x-scheme-handler/bjnb;
Categories=AudioVideo;
```
When I click on this button I get a "sorry" pop up that reads `Could not find the program '/opt/BlueJeans/bluejeans-v2'`

And I do not have an `/opt/` dir so this does not seem crazy

##### Launching the app via command line

I tried next to launch via command line, running `bluejeans` and do get the window to open, but it never leaves the logo page for me to sign in or launch a call. The output is:
```bash
# bluejeans
{"message":"Launching app...","level":"info","timestamp":"2020-05-01 20:50:05"}
{"message":"App version - 2.1.0","level":"info","timestamp":"2020-05-01 20:50:05"}
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
{"message":"Empty data passed to determineMsgChannel function","level":"error","timestamp":"2020-05-01 20:50:05"}
{"message":"Config.xml file copied successfully","level":"info","timestamp":"2020-05-01 20:50:05"}
{"message":"System OS details - {\"os\":\"linux\",\"dist\":\"Raspbian\"}","level":"info","timestamp":"2020-05-01 20:50:05"}
{"message":"Detector service copied successfully...","level":"info","timestamp":"2020-05-01 20:50:05"}
{"message":"Detector service not running ...","level":"info","timestamp":"2020-05-01 20:50:05"}
{"message":"Trying to start detector service...","level":"info","timestamp":"2020-05-01 20:50:05"}
{"message":"Detector service started successfully....!!","level":"info","timestamp":"2020-05-01 20:50:05"}
Constructing deviceEnumerator object:Fri May 01 2020 20:50:06 GMT+0100 (British Summer Time)
20:50:06.599          critsec:1187 !Mutex created
20:50:06.600          critsec:1259  Mutex: thread thr0x7fc731cd6cc0 is waiting
20:50:06.600          critsec:1281  Mutex acquired by thread thr0x7fc731cd6cc0
20:50:06.600          critsec:1317  Mutex released by thread thr0x7fc731cd6cc0
20:50:06.600   os_core_unix.c:197  pjlib 2.0.1 for POSIX initialized
20:50:06.600      cachingpool:1187  Mutex created
20:50:06.600      cachingpool:1259  Mutex: thread thr0x7fc731cd6cc0 is waiting
20:50:06.600      cachingpool:1281  Mutex acquired by thread thr0x7fc731cd6cc0
20:50:06.600      cachingpool:1317  Mutex released by thread thr0x7fc731cd6cc0
20:50:06.601    FbrCpuMonitor:70  Changing cpu upgrade time from 5 to 5 secs. Cpu min threshold from 60 to 60 
20:50:06.601    FbrCpuMonitor:81  Changing max threshold from 75 to 75 
VideoEnumerator::VideoEnumerator
20:50:06.603      cachingpool:1187 !.Mutex created
20:50:06.603      cachingpool:1259  .Mutex: thread FiberMainThread is waiting
20:50:06.603      cachingpool:1281  .Mutex acquired by thread FiberMainThread
20:50:06.603      cachingpool:1317  .Mutex released by thread FiberMainThread
20:50:06.603         mtxpjsua:1187  .Mutex created
20:50:06.603   sip_endpoint.c:447  .Creating endpoint instance...
20:50:06.603      cachingpool:1259  .Mutex: thread FiberMainThread is waiting
20:50:06.603      cachingpool:1281  .Mutex acquired by thread FiberMainThread
20:50:06.603      cachingpool:1317  .Mutex released by thread FiberMainThread
20:50:06.603          critsec:1259  .Mutex: thread FiberMainThread is waiting
20:50:06.603          critsec:1281  .Mutex acquired by thread FiberMainThread
20:50:06.603          critsec:1259  .Mutex: thread FiberMainThread is waiting
20:50:06.603          critsec:1281  .Mutex acquired by thread FiberMainThread
20:50:06.603          critsec:1317  .Mutex released by thread FiberMainThread
20:50:06.603          critsec:1317  .Mutex released by thread FiberMainThread
20:50:06.603 ept0x18fbb1da037:1187  .Mutex created
20:50:06.603 edpt0x18fbb1d7f0:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d7fb3:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d7fcf:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d7fd6:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d7fdd:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d4442:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d445c:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d4478:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d4495:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d44b1:1187  .Mutex created
20:50:06.603 mtx0x18fbb1d44ce:1187  .Mutex created
20:50:06.603 mtx0x18fbb1da056:1187  .Mutex created
20:50:06.603 mtx0x18fbb1da072:1187  .Mutex created
20:50:06.603 mtx0x18fbb1da08f:1187  .Mutex created
20:50:06.603 mtx0x18fbb1da0ab:1187  .Mutex created
20:50:06.603 mtx0x18fbb1da0c8:1187  .Mutex created
20:50:06.603 mtx0x18fbb1da0e4:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9e05:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9e21:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9e3e:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9e5a:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9e77:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9e93:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9eb0:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9ecc:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9ee9:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9f1a:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9f37:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9f53:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9f70:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9f8c:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9fa9:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9fc5:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9fe2:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9d1a:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9d37:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9d53:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9d70:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9d8c:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9da9:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9dc5:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d9de2:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d451a:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4537:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4553:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4570:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d458c:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d45a9:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d45c5:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d45e2:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d461a:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4637:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4653:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4670:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d468c:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d46a9:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d46c5:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d46e2:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d471a:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4737:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4753:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d4770:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d478c:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d47a9:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d47c5:1187  .Mutex created
20:50:06.604 mtx0x18fbb1d47e2:1187  .Mutex created
20:50:06.604 ioq0x18fbb1d47e9:1187  .Mutex created
20:50:06.604            pjlib:269  .select() I/O Queue created (0x18fbb1d7f090)
20:50:06.604 ioq0x18fbb1d47e9:1259  .Mutex: thread FiberMainThread is waiting
20:50:06.605 ioq0x18fbb1d47e9:1281  .Mutex acquired by thread FiberMainThread
20:50:06.605 ioq0x18fbb1d47e9:1317  .Mutex released by thread FiberMainThread
20:50:06.605 mtx0x18fbb1d7fcf:1259  .Mutex: thread FiberMainThread is waiting
20:50:06.605 mtx0x18fbb1d7fcf:1281  .Mutex acquired by thread FiberMainThread
20:50:06.605 ioq0x18fbb1d47e9:1259  .Mutex: thread FiberMainThread is waiting
20:50:06.605 ioq0x18fbb1d47e9:1281  .Mutex acquired by thread FiberMainThread
20:50:06.605 ioq0x18fbb1d47e9:1317  .Mutex released by thread FiberMainThread
20:50:06.605 mtx0x18fbb1d7fcf:1317  .Mutex released by thread FiberMainThread
20:50:06.605   sip_endpoint.c:226  .Module "mod-msg-print" registered
20:50:06.605          hashtbl:110  .hash table 0x18fbb1d47ed8 created from pool pept0x18fbb1da0000
20:50:06.605 tmgr0x18fbb1d47f:1187  .Mutex created
20:50:06.605  sip_transport.c:1191  .Transport manager created.
20:50:06.605      pjsua_timer:1187  .Mutex created
20:50:06.605     pjsua_core.c:1656  .PJSUA state changed: NULL --> CREATED
{"message":"Clicked Preferences","level":"info","timestamp":"2020-05-01 20:50:18"}
{"message":"IPC called for GET_PREFERENCES","level":"info","timestamp":"2020-05-01 20:50:19"}
{"message":"Preferences Window closed","level":"info","timestamp":"2020-05-01 20:50:22"}
{"message":"mainwindow close called","level":"info","timestamp":"2020-05-01 20:50:30"}
{"message":"Should close via DS - true","level":"info","timestamp":"2020-05-01 20:50:30"}
{"message":"Called DS close handle..","level":"info","timestamp":"2020-05-01 20:50:30"}
{"message":"window-all-closed called","level":"info","timestamp":"2020-05-01 20:50:32"}
{"message":"Should close via DS - true","level":"info","timestamp":"2020-05-01 20:50:32"}
{"message":"Called DS close handle..","level":"info","timestamp":"2020-05-01 20:50:32"}
```


**Expected behavior**
I expected the shortcut in the the start menu to launch bluejeans application and allow for me to login/join a call.

**Screenshots**
N/A, I think the copy paste error message is better than the screenshot. Can add later if needed.

**Additional context**
N/A

**Notify maintainers**
@veprbl  - Thank you!

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```bash
# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/qr6dpv0wl37p00rdj5pijn1mkz0wfkwd-bash-interactive-4.4-p23-dev
copying path '/nix/store/qr6dpv0wl37p00rdj5pijn1mkz0wfkwd-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.32, NixOS, 20.09pre221706.b61999e4ad6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre221706.b61999e4ad6, home-manager, nixpkgs-unstable-20.09pre221814.10100a97c89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86499

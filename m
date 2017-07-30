From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 7.0.2 tabs crash
Date: Sun, 30 Jul 2017 22:29:58 +0000
Message-ID: <27759.c318934513@nixpkgs.nixlore.dev>
In-Reply-To: <27759@nixpkgs.nixlore.dev>
References: <27759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27759#issuecomment-318934513
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually get the same thing:

```bash
tor-browser 
Fontconfig warning: line 145: blank doesn't take any effect anymore. please remove it from your fonts.conf
Jul 30 18:26:10.758 [notice] Tor 0.3.0.9 (git-22b3bf094e327093) running on Linux with Libevent 2.0.22-stable, OpenSSL 1.0.2k and Zlib 1.2.11.
Jul 30 18:26:10.758 [notice] Tor can't help you if you use it wrong! Learn how to be safe at https://www.torproject.org/download/download#warning
Jul 30 18:26:10.759 [notice] Read configuration file "/nix/store/qmr3fsdd39qiz6jc4qq9mp4c9jp3nisl-tor-browser-7.0.2/share/tor-browser/TorBrowser/Data/Tor/torrc-defaults".
Jul 30 18:26:10.759 [notice] Read configuration file "/home/nequi/.local/share/tor-browser/TorBrowser/Data/Tor/torrc".
Jul 30 18:26:10.764 [notice] Opening Socks listener on 127.0.0.1:9150
Jul 30 18:26:10.764 [notice] Opening Control listener on 127.0.0.1:9151
Jul 30 18:26:10.000 [notice] Parsing GEOIP IPv4 file /nix/store/qmr3fsdd39qiz6jc4qq9mp4c9jp3nisl-tor-browser-7.0.2/share/tor-browser/TorBrowser/Data/Tor/geoip.
Jul 30 18:26:10.000 [notice] Parsing GEOIP IPv6 file /nix/store/qmr3fsdd39qiz6jc4qq9mp4c9jp3nisl-tor-browser-7.0.2/share/tor-browser/TorBrowser/Data/Tor/geoip6.
Jul 30 18:26:11.000 [notice] Bootstrapped 0%: Starting
Jul 30 18:26:11.000 [notice] New control connection opened from 127.0.0.1.
Jul 30 18:26:11.000 [notice] Starting with guard context "default"
Jul 30 18:26:11.000 [notice] New control connection opened from 127.0.0.1.
Jul 30 18:26:11.000 [notice] Bootstrapped 5%: Connecting to directory server
Jul 30 18:26:12.000 [notice] Bootstrapped 10%: Finishing handshake with directory server
Jul 30 18:26:12.000 [notice] Bootstrapped 15%: Establishing an encrypted directory connection
Jul 30 18:26:12.000 [notice] Bootstrapped 20%: Asking for networkstatus consensus
Jul 30 18:26:12.000 [notice] Bootstrapped 25%: Loading networkstatus consensus
Jul 30 18:26:13.000 [notice] Bootstrapped 45%: Asking for relay descriptors
Jul 30 18:26:13.000 [notice] I learned some more directory information, but not enough to build a circuit: We need more microdescriptors: we have 72/6840, and can only build 0% of likely paths. (We have 0% of guards bw, 0% of midpoint bw, and 4% of exit bw = 0% of path bw.)
Jul 30 18:26:13.000 [notice] Bootstrapped 50%: Loading relay descriptors
Jul 30 18:26:14.000 [notice] Bootstrapped 55%: Loading relay descriptors
Jul 30 18:26:15.000 [notice] Bootstrapped 62%: Loading relay descriptors
Jul 30 18:26:15.000 [notice] Bootstrapped 67%: Loading relay descriptors
Jul 30 18:26:15.000 [notice] Bootstrapped 72%: Loading relay descriptors
Jul 30 18:26:15.000 [notice] Bootstrapped 80%: Connecting to the Tor network
Jul 30 18:26:15.000 [notice] Our directory information is no longer up-to-date enough to build circuits: We're missing descriptors for some of our primary entry guards
Jul 30 18:26:15.000 [notice] Bootstrapped 85%: Finishing handshake with first hop
Jul 30 18:26:15.000 [notice] We now have enough directory information to build circuits.
Jul 30 18:26:17.000 [notice] Bootstrapped 90%: Establishing a Tor circuit
Jul 30 18:26:18.000 [notice] Tor has successfully opened a circuit. Looks like client functionality is working.
Jul 30 18:26:18.000 [notice] Bootstrapped 100%: Done
[Parent 3161] WARNING: pipe error (40): Connection reset by peer: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 322
[Parent 3161] WARNING: pipe error (43): Connection reset by peer: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 322
[Parent 3161] WARNING: pipe error (45): Connection reset by peer: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 322
[Parent 3161] WARNING: pipe error (47): Connection reset by peer: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 322

###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0083,name=PBrowser::Msg_LoadRemoteScript) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x2C006A,name=PBrowser::Msg_LoadURL) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0087,name=PBrowser::Msg_SetDocShellIsActive) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x2C006B,name=PBrowser::Msg_UpdateDimensions) Channel error: cannot send/recv


###!!! [Parent][RunMessage] Error: Channel error: cannot send/recv

[Parent 3161] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22

###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0086,name=PBrowser::Msg_Destroy) Channel error: cannot send/recv

[Parent 3161] WARNING: waitpid failed pid:3273 errno:10: file /home/debian/build/tor-browser/ipc/chromium/src/base/process_util_posix.cc, line 268
Jul 30 18:26:20.000 [notice] New control connection opened from 127.0.0.1.
Jul 30 18:26:20.000 [notice] New control connection opened from 127.0.0.1.
[Parent 3161] WARNING: pipe error (47): Connection reset by peer: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 322
[Parent 3161] WARNING: pipe error (60): Connection reset by peer: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 322

###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0083,name=PBrowser::Msg_LoadRemoteScript) Channel error: cannot send/recv

[Parent 3161] WARNING: pipe error (62): Connection reset by peer: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 322
[Parent 3161] WARNING: pipe error (64): Connection reset by peer: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/ipc_channel_posix.cc, line 322

###!!! [Parent][MessageChannel] Error: (msgtype=0x2C006A,name=PBrowser::Msg_LoadURL) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0087,name=PBrowser::Msg_SetDocShellIsActive) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x2C006B,name=PBrowser::Msg_UpdateDimensions) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x2C006D,name=PBrowser::Msg_Activate) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0001,name=PBrowser::Msg_AsyncMessage) Channel error: cannot send/recv


###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0001,name=PBrowser::Msg_AsyncMessage) Channel error: cannot send/recv


###!!! [Parent][RunMessage] Error: Channel error: cannot send/recv

[Parent 3161] WARNING: FileDescriptorSet destroyed with unconsumed descriptors: file /home/debian/build/tor-browser/ipc/chromium/src/chrome/common/file_descriptor_set_posix.cc, line 22

###!!! [Parent][MessageChannel] Error: (msgtype=0x2C0086,name=PBrowser::Msg_Destroy) Channel error: cannot send/recv

[Parent 3161] WARNING: waitpid failed pid:3345 errno:10: file /home/debian/build/tor-browser/ipc/chromium/src/base/process_util_posix.cc, line 268

```

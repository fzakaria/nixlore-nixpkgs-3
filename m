From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: Workaround xterm not in focus
Date: Wed, 10 Jan 2018 22:36:30 +0000
Message-ID: <33719.c356760761@nixpkgs.nixlore.dev>
In-Reply-To: <33719@nixpkgs.nixlore.dev>
References: <33719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33719#issuecomment-356760761
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
subtest: Xorg keymap
machine: must succeed: DISPLAY=:0 xterm -class testterm -fullscreen -e /nix/store/mz5w2zvd6wr0hffxd490kwsgfhf24knx-test-input-reader 'homerow' 'a' 'a' 'homerow' 's' 'r' 'homerow' 'd' 's' 'homerow' 'f' 't' 'homerow' 'j' 'n' 'homerow' 'k' 'e' 'homerow' 'l' 'i' 'homerow' 'semicolon' 'o' &
machine: exit status 0
machine: must succeed: for i in $(seq 600); do if [ -e '/tmp/reader.ready' ]; then cat '/tmp/reader.ready' && rm -f '/tmp/reader.ready' && exit 0; fi; sleep 0.1; done; echo timed out after 60 seconds >&2; exit 1
machine# [   21.098118] homerow[1037]: Waiting for 'a' to be typed
machine: exit status 0
machine: must succeed: /nix/store/80n0ywl2wak1hy2jp0hxnd7zk6i47086-xdotool-3.20160805.1/bin/xdotool search --class testterm windowactivate --sync
machine# XGetWindowProperty[_NET_WM_DESKTOP] failed (code=1)
machine# XGetWindowProperty[_NET_ACTIVE_WINDOW] failed (code=1)
machine: exit status 0
machine: sending monitor command: sendkey a
machine: must succeed: for i in $(seq 600); do if [ -e '/tmp/reader.ready' ]; then cat '/tmp/reader.ready' && rm -f '/tmp/reader.ready' && exit 0; fi; sleep 0.1; done; echo timed out after 60 seconds >&2; exit 1
machine# timed out after 60 seconds
machine: exit status 1
machine: output: 
error: command `for i in $(seq 600); do if [ -e '/tmp/reader.ready' ]; then cat '/tmp/reader.ready' && rm -f '/tmp/reader.ready' && exit 0; fi; sleep 0.1; done; echo timed out after 60 seconds >&2; exit 1' did not succeed (exit code 1)
collecting coverage data
machine: running command: test -e /sys/kernel/debug/gcov
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
1 out of 2 tests succeeded
```
I'm honestly not sure but perhaps we would need to `sleep` for a moment after the test xterm is launched before trying to bring it into focus? Or just disable xterm desktop manager for these tests so there aren't two of them to begin with 😆

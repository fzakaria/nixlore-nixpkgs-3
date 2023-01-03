From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.gnome-disk-utility unable to find sgdisk
Date: Tue, 03 Jan 2023 12:43:10 +0000
Message-ID: <62749.c1369725279@nixpkgs.nixlore.dev>
In-Reply-To: <62749@nixpkgs.nixlore.dev>
References: <62749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62749#issuecomment-1369725279
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixos-unstable, seems like recently this error respawned in another way.

When formatting an error appears as "_failed to determine sgdisk version_" and doesn't end up doing anythng. This can be seen in dmesg.
```
[ 1527.239148] sgdisk[7469]: segfault at 0 ip 00007f66c90a86fd sp 00007ffc83f0a368 error 4 in libc.so.6[7f66c8f73000+176000] likely on CPU 3 (core 3, socket 0)
[ 1527.239163] Code: e1 c5 f8 77 c3 0f 1f 84 00 00 00 00 00 f3 0f 1e fa 89 f8 48 89 fa c5 f9 ef c0 25 ff 0f 00 00 3d e0 0f 00 00 0f 87 33 01 00 00 <c5> fd 74 0f c5 fd d7 c1 85 c0 74 57 f3 0f bc c0 c5 f8 77 c3 66 66
```

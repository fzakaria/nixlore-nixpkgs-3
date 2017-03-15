From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Firefox fix
Date: Wed, 15 Mar 2017 13:02:02 +0000
Message-ID: <23917.c286734283@nixpkgs.nixlore.dev>
In-Reply-To: <23917@nixpkgs.nixlore.dev>
References: <23917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23917#issuecomment-286734283
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have your ICU commit on top of current master
```
$ nix-build -Q -A firefox
/nix/store/zhc4plsan742p2by8mm622svb9w59a98-firefox-52.0
```
and the tests show the segfault
```
$ nix-build nixos/release.nix -A tests.firefox.x86_64-linux
[...]
machine# [    9.221513] firefox[950]: segfault at 0 ip 00007f3249b677f6 sp 00007ffe79308528 error 4 in libc-2.25.so[7f3249ae7000+195000]
[...]
```

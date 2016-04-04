From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf now refuses to edit read-only files (was: Citrix Receiver fails to install on 16.03)
Date: Mon, 04 Apr 2016 14:14:44 +0000
Message-ID: <14440.c205313516@nixpkgs.nixlore.dev>
In-Reply-To: <14440@nixpkgs.nixlore.dev>
References: <14440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14440#issuecomment-205313516
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple repro

```
$ cp `which ls` .
$ chmod 444 ls
$ ./without-bug/bin/patchelf --set-rpath /blah/without ls
$ ./with-bug/bin/patchelf --set-rpath /blah/with ls
open: Permission denied
```

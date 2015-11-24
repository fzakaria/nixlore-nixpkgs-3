From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Tue, 24 Nov 2015 14:42:22 +0000
Message-ID: <11079.c159288959@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-159288959
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

issue identified using `strace -f -e trace=open`

Jack is a client/server mechanism.  All clients must use the same shared-library (libjack.so.0).
This library can be provided by different implementations (ie. jack1, jack2) and there must always only be one.  In traditional unix,  libjack.so is in `/usr/lib` and used by all jack clients.

On NixOS however every client uses its "own" from the /nix/storage/... tree rather than the shared one:

```
$ strace -f -e trace=open jack_capture
[...]
open("/nix/store/l32g7d8xr2vnxdvq211r260nwmmmrprw-libjack2-1.9.10/lib/libjack.so.0", O_RDONLY|O_CLOEXEC) = 3
[...]

$ strace -f -e trace=open jack_lsp
open("/nix/store/yyy0snpj4yhskmd48kvz5npdvzhiql3g-jack1-0.124.1/lib64/libjack.so.0", O_RDONLY|O_CLOEXEC) = 3
[...]
```

This cannot work. 
The server and library are (and must be) considered a single "unit". 

While the library itself is ABI+API compatible to the outside,  the internal behavior of the lib may differ significantly. That is also true for different version of the same jack version (e.g jack2 1.9.10 vs jack2 1.9.11).

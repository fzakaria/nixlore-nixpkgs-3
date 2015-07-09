From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wvdial fails, broken wvstreams?
Date: Thu, 09 Jul 2015 16:06:37 +0000
Message-ID: <8725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8725
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to fire up wvdial it fails with the following error message:

```
% sudo /home/jchee/.nix-profile/bin/wvdial --config=$HOME/wvdial.conf Verizon4G
--> WvDial: Internet dialer version 1.61
--> Initializing modem.
--> Sending: ATZ
ATZ
OK
...
--> Modem initialized.
wvdial: utils/wvtask.cc:410: static void WvTaskMan::_stackmaster(): Assertion `magic_number == -0x123678' failed.
```

Searching around leads to https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=674006 It looks like libwvstreams (a dependency of wvdial) doesn't compile correctly with newer gccs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8725

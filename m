From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add SOPINE / PINE A64-LTS bootloader
Date: Mon, 11 Dec 2017 17:12:33 +0000
Message-ID: <32553.c350791243@nixpkgs.nixlore.dev>
In-Reply-To: <32553@nixpkgs.nixlore.dev>
References: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553#issuecomment-350791243
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[05:32:49] <andi-> Mhmm, hardening disabled. I wonder what it would take to make that compatible with arm. Or even what options there are on ARM.
```
That's what I meant when I said "I bodged this together". This comes from the u-boot derivation, which has `hardeningDisable`, I initially assumed that outside Linux, hardening would fail (or be useless). I did not even research what it did since the build (and bootloader) worked. Now that I [read a bit about hardening in nixpkgs](https://nixos.org/nixpkgs/manual/#sec-hardening-in-nixpkgs), I see that some should work if the code is well made, and some that I do not understand entirely how and if it can affect code built for use outside Linux. e7225c3102a122a0fc689f05008956e66823990e (which I'll squash with the earlier arm-trusted-firmware commit at the end) disables only what seems to be necessary.

Do note that I have no test suite, the only test I'm doing is the "it boots!" test. I'm not even sure where this code lives and how it can be interacted with, if it can be interacted with.

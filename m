From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil-fonts: added charis, doulos, and andika
Date: Sun, 14 Oct 2018 00:39:02 +0000
Message-ID: <48348.c429586782@nixpkgs.nixlore.dev>
In-Reply-To: <48348@nixpkgs.nixlore.dev>
References: <48348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48348#issuecomment-429586782
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for this contribution!

* * *

Your (non-long) descriptions are too long, generally. (The long descriptions are fine).

> Don’t include a period at the end. Don’t include newline characters. Capitalize the first character. For brevity, don’t repeat the name of package — just describe what it does.
— ­https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes

Andika's description would be fine after removing its name from it. Doulos' description isn't far from being short enough, Charis' is definitely too long.

* * *

You will need to add yourself to `maintainers/maintainer-list.nix`. (This is why the CI barked.)

* * *

Charis doesn't build here:

```
building '/nix/store/irh4ynr3igpj80yl789f3h5c4qpf5qrh-charis-sil-5.000.drv'...
trying https://software.sil.org/downloads/r/charis/CharisSIL-5.000.zip
[...]
fixed-output derivation produced path '/nix/store/22sblvspmkf0xhczvc20fm545gi06kxx-charis-sil-5.000'
with sha256 hash '1a220s8n0flvcdkazqf5g10v6r55s2an308slvvarynpj6l7x27n' instead of the
expected hash '1zw5n52xgii2lh325aqzlb0dj0fdybarkqj7hznnx1xxb6wmgbql'
error: build of '/nix/store/irh4ynr3igpj80yl789f3h5c4qpf5qrh-charis-sil-5.000.drv' failed
```

The other two are fine.

* * *

For anyone wondering why Andika isn't suffixed with `-sil` while the other two are, it seems that upstream names them like that. The derivation seems to be heavily inspired from Gentium's, if anyone wonders about the way this is written.

@f--t, If you have any questions, please ask. With those nitpicks taken care of I think this can be merged.

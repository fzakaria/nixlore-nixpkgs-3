From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Tue, 09 Jul 2019 22:30:58 +0000
Message-ID: <45345.c509834001@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-509834001
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test installer.simpleUefiGrub

Here it fails with:

```
ub.drv'...
starting VDE switch for network 1
running the VM test script
error: syntax error at (eval 21) line 115, near "() "
syntax error at (eval 21) line 148, near ";
}"
(0.00 seconds)
syntax error at (eval 21) line 115, near "() "
syntax error at (eval 21) line 148, near ";
}"
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
(0.00 seconds)
builder for '/nix/store/qb2j9m2gikch879ipfrgbgixlgyvr5l5-vm-test-run-installer-simpleUefiGrub.drv' failed with exit code 2
```

The syntax errors happening in the newly added branch in the tests. The clone tests do work, though.

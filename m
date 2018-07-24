From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Tue, 24 Jul 2018 08:41:22 +0000
Message-ID: <29441.c407328850@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-407328850
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) I agree that `cryptkey` has its uses, but it feels like a hack to me, as it works only because attsets get sorted by nix.
   (SLNOS has a toposorting patch for that, but I didn't get around to contributing it to nixos.)

2) This PR gives more freedom than `cryptkey` approach, with this PR I can still change passphrases to LUKS containers independently.

This PR also adds some useful things like syntax checking initrd scripts and disabling tty echo for the whole passphrase entry part of the initrd so that you won't leak characters between cryptsetup invocations even if you type at the speed of light.

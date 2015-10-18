From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support network in initrd and entering LUKS passphrase via SSH
Date: Sun, 18 Oct 2015 19:43:09 +0000
Message-ID: <10460.c149041449@nixpkgs.nixlore.dev>
In-Reply-To: <10460@nixpkgs.nixlore.dev>
References: <10460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10460#issuecomment-149041449
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've thought more about this; in my attack description, the attacker needs to be able to extract raw disk image, so even if we hide SSH keys from regular users, the attack can still be performed with extra (0) step "Extract raw disk image; extract SSH keys from unencrypted initrd which must be somewhere on the disk". So I guess this risk is inseparable from the feature, but requirements for simultaneous disk image and network channel access makes this difficult enough.

From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable - luks ssh unlock bug
Date: Thu, 11 Oct 2018 18:46:08 +0000
Message-ID: <47529.c429074947@nixpkgs.nixlore.dev>
In-Reply-To: <47529@nixpkgs.nixlore.dev>
References: <47529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47529#issuecomment-429074947
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also running into this issue, but my setup is somewhat different because I have a [module that uses tinyssh](https://github.com/lopsided98/nixos-config/blob/master/modules/system/boot/initrd-decryptssh.nix) (which supports ed25519 keys) instead of dropbear.

My module sets the SSH shell to a script which calls `cryptsetup-askpass`, but I don't see any equivalent code in nixpkgs for dropbear. I pretty sure I copied a lot of this code from nixpkgs, so I am wondering what I am missing. How do you have dropbear configured to call `cryptsetup-askpass`?

I looks like lots of changes were made to the LUKS code recently, and no one tested them with SSH unlocking.

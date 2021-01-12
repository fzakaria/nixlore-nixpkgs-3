From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Tue, 12 Jan 2021 23:59:31 +0000
Message-ID: <72401.c759113131@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-759113131
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TLATER systemd cryptsetup support did land, so in theory, we should be able to make use of `systemd-ask-password` and friends to ask for crypto volumes.

However, we'd also need to take a look at the `boot.initrd` options (and modules setting them), and how stage 1/2 would look like with systemd-in-initramfs.

If you want, you can start giving this a try.  I propose joining `#nixos-systemd`, where a lot of the systemd efforts are discussed :-)

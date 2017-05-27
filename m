From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Sat, 27 May 2017 11:11:16 +0000
Message-ID: <23926.c304445518@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-304445518
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagisa I've tested this with `systemd-bootloader` on my local machine -- it seems to correctly remove old entries. Can you repeat my experiment?

1. Move one of kernels in `/boot` to say `/tmp`;
2. `dd if=/dev/zero of=/boot/EFI/nixos/foo.efi` (to fill disk space with a bogus "kernel");
3. `nixos-rebuild switch`.

After it finishes `foo.efi` should be deleted correctly and the moved kernel should appear again, without disk space errors.

@jpotier I'll try to prepare a patch (I'm not very familiar with Perl but it looks straightforward).

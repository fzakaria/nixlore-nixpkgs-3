From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Sat, 26 Jan 2019 18:58:33 +0000
Message-ID: <54625.c457856141@nixpkgs.nixlore.dev>
In-Reply-To: <54625@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#issuecomment-457856141
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I clearly mixed up the branches. I have a client running a version of this patch. I will post the correct branch once I have access to it in a few hours.

@Infinisil The architecture of the EFI boot loader has to be changed on the install ISO, so that the ISO is bootable on these systems. The same config flag is then used to install the correct architecture of grub. Because it affects the ISO as well as grub, I decided to use a generic boot loader flag. Systemd-boot does not support this kind of booting, I could add an assert to systemd-boot to make that clear.

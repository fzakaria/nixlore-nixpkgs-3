From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Tue, 15 Sep 2015 07:29:24 +0000
Message-ID: <9848.c140304532@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140304532
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think the main point of those fstab options is to be able to mount as a user. I'm not certain of extending our setuid usage for this (by default).

BTW, for you it's probably easier to add `security.setuidPrograms` into your `configuration.nix` than maintaining a patch atop nixpkgs.

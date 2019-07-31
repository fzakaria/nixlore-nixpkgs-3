From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Can't find efibootmgr
Date: Wed, 31 Jul 2019 16:21:43 +0000
Message-ID: <65658.c516920692@nixpkgs.nixlore.dev>
In-Reply-To: <65658@nixpkgs.nixlore.dev>
References: <65658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65658#issuecomment-516920692
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking back at this patch
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/firmware/fwupd/fix-paths.patch#L42

that's probably not right.

Probably all calls to `fu_common_find_program_in_path` need to be removed and it should just
be a string to the executable.

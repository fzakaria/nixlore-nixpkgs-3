From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use File::Spec to remove double backslashes from grub conf file
Date: Wed, 17 Feb 2016 17:10:42 +0000
Message-ID: <12956.c185304411@nixpkgs.nixlore.dev>
In-Reply-To: <12956@nixpkgs.nixlore.dev>
References: <12956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12956#issuecomment-185304411
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else stumbles upon the same issue I've had with pygrub and NixOS, I found a workaround:

Apparently, this is only an issue if your /boot partition is formatted with ext2/3/4. If you format the /boot partition using fat32, reiserfs, or some other format, the double-backslash is ignored by pygrub.

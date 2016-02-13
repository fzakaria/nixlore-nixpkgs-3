From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use File::Spec to remove double backslashes from grub conf file
Date: Sat, 13 Feb 2016 13:38:34 +0000
Message-ID: <12956.c183665672@nixpkgs.nixlore.dev>
In-Reply-To: <12956@nixpkgs.nixlore.dev>
References: <12956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12956#issuecomment-183665672
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be safer and cleaner to prevent the extra slash getting in the relevant variables (`$grubBoot->path` I think) in the first place, instead of trying to fix the damage everywhere it's used. I think https://github.com/benwbooth/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl#L140 is the source of the problem.

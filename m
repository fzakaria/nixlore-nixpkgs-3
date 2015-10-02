From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make fstab owner/user/users mount options assert setuid mount/umount
Date: Fri, 02 Oct 2015 09:56:34 +0000
Message-ID: <9998.c144979193@nixpkgs.nixlore.dev>
In-Reply-To: <9998@nixpkgs.nixlore.dev>
References: <9998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9998#issuecomment-144979193
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm :-1:. I don't think we should introduce a legacy mechanism like setuid mount. It will lead to people giving users bad advice ("if you want to mount a USB stick, just make `mount` setuid and add a `user` entry to fstab") while there is a mechanism that doesn't rely on setuid and is better integrated with modern desktop environments (udisks).

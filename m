From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Wed, 16 Sep 2015 06:12:43 +0000
Message-ID: <9848.c140640044@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-140640044
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this thread's syntax seems broken in a way I haven't yet seen on GitHub. I'm unable to completely fix it within a minute or two.

> what do you think of fstab generation asserting setuid mount/umount then? It should abort if it knows that part of fstab is not going to work.

I think warning when the options are specified an wouldn't work is fine. It could even advise you to add (u)mount to `security.setuidPrograms`.

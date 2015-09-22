From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make fstab owner/user/users mount options assert setuid mount/umount
Date: Tue, 22 Sep 2015 17:06:26 +0000
Message-ID: <9998.c142350942@nixpkgs.nixlore.dev>
In-Reply-To: <9998@nixpkgs.nixlore.dev>
References: <9998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9998#issuecomment-142350942
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than (u)mount being setuid by default or not, I care about giving
the user the choice, and trusting that the user is smart enough to
make that decision.  If a user is asking for something as widespread
as this, I'd say tell them what they need to do to get there, not what
they should be doing instead.  I'd wager that NixOS users are above
average and that most understand the implications of setuid.

On security, I still don't see how setuid (u)mount specifically are
less secure than invoking udisks, dbus, logind, and polkit to do the
same task.  Let's minimize the amount of code running as root too.

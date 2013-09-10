From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils update to 2.23.2 breaks builds
Date: Tue, 10 Sep 2013 13:40:40 +0000
Message-ID: <909.c24160109@nixpkgs.nixlore.dev>
In-Reply-To: <909@nixpkgs.nixlore.dev>
References: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909#issuecomment-24160109
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so after all it does seem that 15f96c8 is the single cause of the many linking problems (and configure-time problems as well, as a consequence). The qt problem is some kind of impurity introduced in .5 update, as I see some parts linking to /usr (it was built on non-chrooted Fedora).

So shall we revert the commit? There is only NEWS for the whole 2.23, and changelogs or git logs are very long. I have no idea how to find out what causes this.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nouveau blocking nvidia driver
Date: Tue, 05 Jul 2016 14:52:52 +0000
Message-ID: <16711.c230501697@nixpkgs.nixlore.dev>
In-Reply-To: <16711@nixpkgs.nixlore.dev>
References: <16711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16711#issuecomment-230501697
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess your problem is that you didn't reboot.

`switch` is much more fragile and it won't e.g. exchange kernel modules AFAIK. Don't get me wrong; `switch` is a great way to apply many other kinds of changes. Note that enabling nvidia automatically blacklists nouveau, but that won't immediately unload it during `switch`. (You probably wouldn't like `switch` to auto-kill your X session, too.)

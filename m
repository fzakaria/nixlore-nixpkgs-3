From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts.fonts requires a reboot
Date: Fri, 31 Jul 2015 15:15:16 +0000
Message-ID: <9027.c126722244@nixpkgs.nixlore.dev>
In-Reply-To: <9027@nixpkgs.nixlore.dev>
References: <9027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9027#issuecomment-126722244
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly certain display-manager is a red herring. Nowadays, fonts are provided by `/etc/fonts`, which is set up in our default to be re-scanned every 30 seconds. (When FcFontSetList is called; beware of applications caching such results.) Running `fc-list` might be a good way to find out the status.

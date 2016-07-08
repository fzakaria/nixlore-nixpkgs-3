From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Plymouth splash screen
Date: Fri, 08 Jul 2016 17:23:52 +0000
Message-ID: <16763.c231420190@nixpkgs.nixlore.dev>
In-Reply-To: <16763@nixpkgs.nixlore.dev>
References: <16763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16763#issuecomment-231420190
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more fiddling and playing with settings I think I've finished this work!
- We now have an option to set console fonts and keymaps early (before LUKS passphrase entering). This is needed because Plymouth prevents doing this while it's running. Also may be a generally nice option.
- Background color is now set to black.

It appears Plymouth reacts correctly to systemd unit status updates. I can't test GDM integration but don't have enough motivation to work on it further -- maybe I'll continue after a major GDM upgrade, which should be coming soon.

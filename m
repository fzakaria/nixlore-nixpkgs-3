From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter: Fix default value of $DISPLAY
Date: Wed, 19 Apr 2017 16:31:18 +0000
Message-ID: <24601.c295334087@nixpkgs.nixlore.dev>
In-Reply-To: <24601@nixpkgs.nixlore.dev>
References: <24601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24601#issuecomment-295334087
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My primary objection is about correctness, not pragmatics, so please go ahead. I don't use these servies, so have no real stake in them.

I'll just note that I think `graphical-session` is the real fix for user services that are part of a graphical session &c. Hard-coding DISPLAY to 0 only works because it's what DISPLAY tends to be in practice, but that's incredibly fragile.  IMO graphical user services are currently completely shoehorned in and should have been implemented by adding stuff to xinitrc/xsession to begin with ... But here we are :)

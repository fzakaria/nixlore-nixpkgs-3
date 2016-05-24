From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: ensure TERMINFO is set before user shells are run
Date: Tue, 24 May 2016 14:07:26 +0000
Message-ID: <15384.c221281944@nixpkgs.nixlore.dev>
In-Reply-To: <15384@nixpkgs.nixlore.dev>
References: <15384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15384#issuecomment-221281944
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the proper solution is to make fish aware that term may change. Version 2.3.0, which i am packaging ATM will pick the TERM variable defined in config.fish, there is no reason it could not also pick TERMINFO\* there before going interactive.

Other shells allow changing the current terminfo on the fly, by updating the underlying ncurses.

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK apps run from emacs daemon do not have KDE style
Date: Tue, 16 Oct 2018 15:17:10 +0000
Message-ID: <48551.c430278659@nixpkgs.nixlore.dev>
In-Reply-To: <48551@nixpkgs.nixlore.dev>
References: <48551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48551#issuecomment-430278659
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behaviors would be hard to change without duplicating KDE environment setting in emacs systemd user service. Since `plasma5` NixOS module does almost none of that environment magic I imagine most of it is done by Plasma itself.

Which means that if you want it, you would have to either "reverse-engineer" those environment computations and add them to `emacs` module (which, I imagine, would be very ugly; also, you would have to repeat that each time you change anything in KDE UI settings), or you can just start `emacs --daemon` from under KDE session instead of running it from systemd.

I suggest doing the latter and closing this.

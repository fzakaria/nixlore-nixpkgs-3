From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Thu, 04 Dec 2014 04:20:36 +0000
Message-ID: <5200.c65535866@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65535866
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following gives a thorough answer to the question.

http://superuser.com/questions/183870/difference-between-bashrc-and-bash-profile/183980#183980

> On modern unices, there's an added complication related to ~/.profile. If you log in in a graphical environment (that is, if the program where you type your password is running in graphics mode), you don't automatically get a login shell that reads ~/.profile. Depending on the graphical login program, on the window manager or desktop environment you run afterwards, and on how your distribution configured these programs, your ~/.profile may or may not be read. If it's not, there's usually another place where you can define environment variables and programs to launch when you log in, but there is unfortunately no standard location.

According to what is said, because my _session manager_ is graphical (I use _Slim_) and thus **not a login shell** it may explain why `~/,profile` is not sourced. I concur that `~/.profile` is indeed sourced
when I deactivate _Slim_.

This is indeed one of the quirky historical linux behavior that you should learn to know (and love?).
As @aragnon said, this is unrelated to nixos (but now with proof and reference) and could be
closed in my opinion.

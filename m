From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Fri, 19 Jan 2018 18:02:44 +0000
Message-ID: <34042.c359043682@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359043682
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A long time ago running something as root would do the same thing as running as a user (before XDG_ existed); I would expect them to not break that behavior or to simply refuse to run, because it is not a supported configuration to run in. 

Now, when you run systemsettings5 as root, you don't see any icons being displayed for example, creating a degraded experience. 

I don't know what systemsettings5 is supposed to do, but I would like it to either say "you are not supposed to run this as root", or run in some way in which it can run as root without any rendering defects. The current situation is that it just does something and it doesn't work.

I wasn't expecting to spend so much time on this, however, since it is only a minor issue. Perhaps a KDE developer could figure out what it is supposed to be doing?

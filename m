From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When logged in with GDM, some e-mail clients cannot connect to e-mail servers
Date: Sat, 10 Jun 2017 11:50:39 +0000
Message-ID: <26178.c307560520@nixpkgs.nixlore.dev>
In-Reply-To: <26178@nixpkgs.nixlore.dev>
References: <26178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26178#issuecomment-307560520
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the process of debugging, i've observed another issue, which complicates debugging a bit.

It looks like GDM is somehow caching user's `dconf` settings between logins. Because of this, i have to restart the machine after each modification. Just logging out and in is not enough.

For example, if i log out from a GNOME session, log in from a console, remove my `.config` completely, and log in to a GNOME session again, all the application launchers on the dash are still there.  Similarly, if i have my full `.config` in a fresh account, Evolution is not working, so i try to leave only my `.config/evolution`, to log out and to log in again, but Evolution is still not working until i restart the machine.  Strange...

*Update.* I reproduced this "caching" behaviour of GDM on Ubuntu, so this is not a NixOS issue.

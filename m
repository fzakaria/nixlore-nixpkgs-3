From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Thu, 05 Sep 2019 22:34:14 +0000
Message-ID: <65069.c528617525@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-528617525
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup Are you ready for another round ? I have updated my branch, and I am now using an FHS (as expected) to work around programs looking in /bin/ and /usr/bin directly.

You should remove `/etc/ccpd.conf` and `/etc/cups/ppd/<printer-name>.ppd`, and reinstall the printer in cups with `lpadmin` and in ccpd with `ccpdadmin` after your `nixos-rebuild switch`

Everything works for me, except for some connection issues. The cups filters pipeline works with all the ghostcript opvp binary sh*t stuf, and ccpd seems to be able to listen on the local network, and on /dev/lp0.

Once everything is set up, it should be working just like that.

In case of issues, I am very interested in the output of
- `sudo journalctl --unit=cups.service -xe`
- `sudo journalctl --unit=ccpd.service -xe`
- `sudo netstat -lptu`

other interesting traces can be obtained by running ccpd by hand. You ust first stop the ccpd service, then ensure that all the sub-processes are dead (`ps axu | grep ccpd` and `kill -9` manually). ccpd in FHS seems pretty resistant to kills.
- `sudo strace -ff -s1000 ccpd`

PS: You should really setup an udev rule, your script will come in the way sooner or later. There has been reports of users that had to plug the printer before starting ccpd for example. See https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-524233780

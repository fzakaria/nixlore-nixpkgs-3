From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Fri, 18 Oct 2013 19:49:49 +0000
Message-ID: <1090.c26624533@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26624533
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I advise you that for every module, run clean vm test to avoid
such problems.
On Oct 18, 2013 9:23 PM, "Bjørn Forsman" notifications@github.com wrote:

> Now I've tested it. I used the example config, but without the mail
> command. On the initial build:
> 
> $ sudo nixos-rebuild test
> [...]
> chown: invalid user: ‘munin:munin
> 
> I forgot to look at what the permissions on /var/www/munin etc. were
> before I re-ran the rebuild command. On the second nixos-rebuild there was
> no warning/error message and /var/www/munin is now definitely owned by
> munin:munin.
> 
> But more importantly, I'm not getting any graphs in /var/www/munin. It's
> been more than 20 minutes and still nothing. I can see that munin-cron is
> run periodically:
> 
> $ journalctl -f
> Oct 18 21:05:01 nixos-laptop cron[2453]: (munin) CMD (/nix/store/lpjyrkrpr1awsghsi6p9058dfd0jprdj-munin-2.0.17/bin/munin-cron --config /nix/store/pkg1s83szrhbhw2ai6nwfy2kf5k7lzk5-munin.conf)
> Oct 18 21:05:01 nixos-laptop munin-node[2456]: 2013/10/18-21:05:01 CONNECT TCP Peer: "[::ffff:127.0.0.1]:46580" Local: "[::ffff:127.0.0.1]:4949"
> Oct 18 21:05:02 nixos-laptop cron[2452]: [64B blob data]
> 
> My first attempt at debugging this was to manually run the cron command
> from the above log:
> 
> $ sudo -u munin /nix/store/lpjyrkrpr1awsghsi6p9058dfd0jprdj-munin-2.0.17/bin/munin-cron --config /nix/store/pkg1s83szrhbhw2ai6nwfy2kf5k7lzk5-munin.conf
> not a reference at /nix/store/lpjyrkrpr1awsghsi6p9058dfd0jprdj-munin-2.0.17/lib/perl5/site_perl/Munin/Master/Utils.pm line 863.
> 
> @iElectric https://github.com/iElectric any ideas?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26622697
> .

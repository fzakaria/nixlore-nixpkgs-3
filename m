From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add piwik package and service
Date: Fri, 19 May 2017 08:37:27 +0000
Message-ID: <25266.c302644014@nixpkgs.nixlore.dev>
In-Reply-To: <25266@nixpkgs.nixlore.dev>
References: <25266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25266#issuecomment-302644014
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alphor nothing to be sorry about. 😃 Yes, `piwik-package` the right branch. I just updated to piwik 3.0.4 and noticed a problem, it seems like php-fpm is not reloaded, only nginx, and therefore piwik_setup_update is not triggered to perform a database upgrade… ☹️ I'll ask in #nixos, or do you know how to do this?

Regarding the filesystem structure: I also thought about a lockdir as I could create and use them easily, but also could not solve the migrate and cleanup issue automatically…

`tmpfiles` was new to me, but only a partial solution because the other part needs to be persistent, at least as long the install wizard has to be run by hand.
This part from the `systemd.tmpfiles.rules` docs makes me wonder where I can actually apply them at all:

        You should not use this option to create
        files required by systemd services, since there is no
        guarantee that <command>systemd-tmpfiles</command> runs when
        the system is reconfigured using
        <command>nixos-rebuild</command>.

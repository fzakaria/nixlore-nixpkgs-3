From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Interactions of `restartIfChanged, reloadIfChanged, stopIfChanged` is fragile
Date: Thu, 17 Dec 2020 21:50:16 +0000
Message-ID: <49528.c747723198@nixpkgs.nixlore.dev>
In-Reply-To: <49528@nixpkgs.nixlore.dev>
References: <49528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49528#issuecomment-747723198
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came here from https://github.com/NixOS/nixpkgs/issues/49415.
It looks like I had an instance where:
* kresd has a new configuration file
* nixos-rebuild stops kresd
* an acme timer starts kresd again, with the old configuration
* systemd is restarted
* `kresd@1.service: Current command vanished from the unit file, execution of the command list won't be resumed.`
* kresd is not restarted with the new configuration

This is a case where `stopIfChanged` should be false:

https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-602111298
> systemctl restart has the problem that it is less correct and can lead to subtle bugs. Hence we don't default to it. See
>       systemd.services.<name>.stopIfChanged
           If set, a changed unit is restarted by calling systemctl stop in the old
           configuration, then systemctl start in the new one. Otherwise, it is restarted in a
           single step using systemctl restart in the new configuration. The latter is less
           correct because it runs the ExecStop commands from the new configuration.
> Moving the stop to after the daemon-reload has similar problems. and would be a major breaking change IMO

but kresd has no `ExecStop` stanza, so it's not a problem here. (cc @vcunat, maintainer)

My suggestion: what if we make all services without `ExecStop` `stopIfChanged=false` ?

From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission: refactor preStart into script; add test
Date: Mon, 19 Mar 2018 05:56:57 +0000
Message-ID: <37329.c374108900@nixpkgs.nixlore.dev>
In-Reply-To: <37329@nixpkgs.nixlore.dev>
References: <37329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37329#issuecomment-374108900
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of output from test, showing logging of pre-start commands.

I'm a supporter of the verbose logging but not sure if it's standard.

~~~
machine# [   12.136757] systemd[1]: Starting Transmission BitTorrent Service...
machine# [   12.188112] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + for DIR in '/var/lib/transmission' '/var/lib/transmission/.config/transmission-daemon' '/var/lib/transmission/Downloads' '/var/lib/transmission/.incomplete'
machine# [   12.209280] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + mkdir -p /var/lib/transmission
machine# [   12.227633] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + chmod 770 /var/lib/transmission
machine# [   12.242598] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + for DIR in '/var/lib/transmission' '/var/lib/transmission/.config/transmission-daemon' '/var/lib/transmission/Downloads' '/var/lib/transmission/.incomplete'
machine# [   12.262423] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + mkdir -p /var/lib/transmission/.config/transmission-daemon
machine# [   12.285629] dhcpcd[653]: dev: loaded udev
machine# [   12.297089] systemd[1]: Started Permit User Sessions.
machine# [   12.307783] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + chmod 770 /var/lib/transmission/.config/transmission-daemon
machine# [   12.326262] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + for DIR in '/var/lib/transmission' '/var/lib/transmission/.config/transmission-daemon' '/var/lib/transmission/Downloads' '/var/lib/transmission/.incomplete'
machine# [   12.342075] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + mkdir -p /var/lib/transmission/Downloads
machine# [   12.353131] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + chmod 770 /var/lib/transmission/Downloads
machine# [   12.366193] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + for DIR in '/var/lib/transmission' '/var/lib/transmission/.config/transmission-daemon' '/var/lib/transmission/Downloads' '/var/lib/transmission/.incomplete'
machine# [   12.374452] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + mkdir -p /var/lib/transmission/.incomplete
machine# [   12.378337] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + chmod 770 /var/lib/transmission/.incomplete
machine# [   12.383151] 9pdd8kpa2p2i7rl1v63whjnxv93n2qqc-transmission-pre-start[651]: + cp -f /nix/store/zchiknkjz1r9yah6jy8lafbk8qndj0k3-settings.json /var/lib/transmission/.config/transmission-daemon/settings.json
 Prompts.
machine# [   12.409179] systemd[1]: Started Transmission BitTorrent Service.
~~~

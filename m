From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 06 Mar 2019 14:10:10 +0000
Message-ID: <56922.r211242663@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#pullrequestreview-211242663
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall it looks like a good first draft. Thanks for working on it! :+1: 

When running the daemon with an empty configuration I received a bunch of warnings which we might want to investigate:

```
server# [    8.219413] knotd[792]: 2019-03-06T14:06:29 info: Knot DNS 2.7.6 starting
server# [    8.221783] knotd[792]: 2019-03-06T14:06:29 info: loading 0 zones
server# [    8.233685] knotd[792]: warning: cannot open persistent timer DB '/nix/store/0sv2dhwmfr3q7y67n2q0jfqipmfmjm5r-knot-dns-2.7.6/var/lib/knot/timers' (not exists)
server# [    8.238169] knotd[792]: 2019-03-06T14:06:29 warning: cannot open persistent timer DB '/nix/store/0sv2dhwmfr3q7y67n2q0jfqipmfmjm5r-knot-dns-2.7.6/var/lib/knot/timers' (not exists)
server# [    8.241953] knotd[792]: 2019-03-06T14:06:29 warning: no zones loaded
server# [    8.244193] knotd[792]: 2019-03-06T14:06:29 info: starting server
server# [    8.246495] knotd[792]: 2019-03-06T14:06:29 info: server started in the foreground, PID 792
server# [    8.249342] knotd[792]: 2019-03-06T14:06:29 info: control, binding to '/run/knot/knot.sock'
server# [    8.252291] knotd[792]: warning: no zones loaded
```

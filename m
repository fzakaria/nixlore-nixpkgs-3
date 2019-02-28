From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Thu, 28 Feb 2019 03:39:17 +0000
Message-ID: <56265.c468125090@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-468125090
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update as of 2019-04-13: Thanks to everyone for their review and feedback. The first batch of changes which have either been reviewed or have a passing NixOS test are now going to be merged into master and then removed from this PR.

---

Quick Summary: PermissionsStartOnly is deprecated and a module that you are listed as a maintainer for uses it. I have patched the module you maintain to not use PermissionsStartOnly anymore, but I would like a module maintainer (ie. you) to review the changes and sign off on it.

More details: https://github.com/NixOS/nixpkgs/issues/53852

Please review the list below for your name and review the changes to your module(s). I haven't ran tests yet, so if you want to run a test and confirm everything is working, that all the changes makes sense, and there won't be any problems from my changes, that would be appreciated.

If you have the ability to merge please go ahead and cherry pick the commit relevant to your module(s) if everything checks out and you're happy with the changes and then check off your module. If you do not have commit access please leave a comment stating that you accept the changes and are OK for them to be merged as is.

If there are problems with the changes it would be great if you could provide a fix, or at least explain what the issue(s) are.

Thank you for your time and effort.

Note: If a module is checked that means no further action is required (because the module has already been merged, deprecated, taken care of by someone else, etc...)

**reviewed**

- [x] collectd @bjornfor @fpletz does the commit listed look good to you?
- [x] gitea
- [x] gollum @jgillich @primeos does the commit listed look good to you?
- [x] lidarr @etu does the commit listed look good to you?
- [x] liquidsoap @ehmry does the commit listed look good to you?
- [x] memcached @coreyoconnor does the commit listed look good to you?
- [x] mesos @cstrahan @kevincox @offlinehacker does the commit listed look good to you?
- [x] minio @edolstra @bachp @ehmry @lethalman does the commit listed look good to you?
- [x] mpd @Fuuzetsu @ehmry @fpletz does the commit listed look good to you?
- [x] munge @rickynils does the commit listed look good to you?
- [x] nexus @aespinosa @ironpinguin @Ma27 does the commit listed look good to you?
- [x] nullmailer @sargon does the commit listed look good to you?
- [x] nzbget
- [x] plexpy taken care of by @bachp in the commit listed
- [x] postgresql-backup @markuskowa does the commit listed look good to you?
- [x] rabbitmq @Profpatsch does the commit listed look good to you?
- [x] redmine
- [x] rss2email @jb55 @Profpatsch does the commit listed look good to you?
- [x] stanchion @mdaiter does the commit listed look good to you?
- [x] syncthing @pshendry @peterhoeg @andrew-d does the commit listed look good to you?
- [x] traefik @vdemeester does the commit listed look good to you?
- [x] zeronet @fgaz does the commit listed look good to you?

**not reviewed, but covered by tests**
- [x] clickhouse @orivej does the commit listed look good to you?
- [x] codimd @WilliButz does the commit listed look good to you?
- [x] couchdb @garbas does the commit listed look good to you?
- [x] etcd @offlinehacker @ehmry @lethalman does the commit listed look good to you?
- [x] influxdb @offlinehacker @zimbatm @ehmry @lethalman does the commit listed look good to you?
- [x] ipfs @fpletz @ehmry @lethalman does the commit listed look good to you?
- [x] jackett @edwtjo does the commit listed look good to you?
- [x] mxisd @mguentner does the commit listed look good to you?
- [x] mysql-backup
- [x] peerflix
- [x] radarr @edwtjo does the commit listed look good to you?
- [x] smokeping
- [x] sonarr @fadenb does the commit listed look good to you?
- [x] vault @rushmorem @LnL7 @offlinehacker @pradeepchhetri does the commit listed look good to you?
- [x] zookeeper @nathan-gs @cstrahan @pradeepchhetri does the commit listed look good to you?

**not reviewed, not covered**
- [x] alerta
- [x] apache-kafka @ragnard does the commit listed look good to you?
- [x] aria2 @jgeerds does the commit listed look good to you?
- [x] autossh @pSub does the commit listed look good to you?
- [x] boinc 
- [x] charybdis @Lassulus @fpletz does the commit listed look good to you?
- [x] confluence
- [x] couchpotato @fadenb does the commit listed look good to you?
- [x] crowd
- [x] dspam @abbradar does the commit listed look good to you?
- [x] firebird @MarcWeber does the commit listed look good to you?
- [x] foundationdb @thoughtpolice does the commit listed look good to you?
- [x] frab @fpletz @markuskowa this is marked as broken, should it be abandoned?
- [x] graylog @fadenb does the commit listed look good to you?
- [x] hbase 
- [x] heartbeat @ehmry @lethalman does the commit listed look good to you?
- [x] hydron
- [x] jira
- [x] kapacitor @offlinehacker @ehmry @lethalman does the commit listed look good to you?
- [x] minidlna
- [x] mopidy @rickynils @fpletz does the commit listed look good to you?
- [x] murmur @jgeerds @wkennington does the commit listed look good to you?
- [ ] [nagios](https://github.com/NixOS/nixpkgs/pull/62061) @thoughtpolice does the commit listed look good to you?
- [x] netadata @lethalman does the commit listed look good to you?
- [x] octoprint @abbradar does the commit listed look good to you?
- [x] opendkim @abbradar does the commit listed look good to you?
- [x] quassel @Phreedom @ttuegel does the commit listed look good to you?
- [x] riemann-dash @rickynils does the commit listed look good to you?
- [x] riemann-tools
- [x] scollector @offlinehacker @ehmry @lethalman does the commit listed look good to you?
- [x] slimserver @phile314 does the commit listed look good to you?
- [x] squid @fpletz does the commit listed look good to you?
- [x] teamspeak3
- [x] unifi

**module to be deprecated**
- [x] ~~emby @fadenb does the commit listed look good to you?~~
- [x] ~~rmilter @avnik @fpletz does the commit listed look good to you?~~
- [x] ~~winstone~~

**modules which I haven't written code for (yet?)**
- [ ] acme
- [ ] aerospike
- [ ] bosun
- [ ] consul
- [ ] datadog-agent
- [ ] dkimproxy-out
- [ ] ejabberd
- [ ] elasticsearch
- [ ] errbot
- [ ] exhibitor
- [ ] firefox
- [ ] gale
- [ ] gammu-smsd
- [ ] geoip-updater
- [ ] gitlab
- [ ] graphite
- [ ] infinoted
- [ ] hydra
- [ ] lirc
- [x] journalwatch
- [ ] kippo
- [ ] kubernetes
- [ ] mattermost
- [ ] matomo
- [ ] matrix-synapse
- [ ] meguca
- [ ] mongodb
- [ ] mwlib
- [ ] neo4j
- [ ] opentsdb
- [ ] plex
- [ ] postgresql
- [ ] postsrsd
- [ ] rethinkdb
- [ ] riak
- [ ] riak-cs
- [ ] spiped
- [ ] squeezelite
- [ ] sslh
- [ ] tarsnap
- [ ] taskserver
- [ ] tomcat
- [ ] tt-rss
- [ ] varnish
- [ ] xrdp

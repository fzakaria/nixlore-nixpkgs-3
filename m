From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] replace deprecated usage of PermissionsStartOnly (part 1)
Date: Mon, 15 Apr 2019 21:05:09 +0000
Message-ID: <59389.c483418442@nixpkgs.nixlore.dev>
In-Reply-To: <59389@nixpkgs.nixlore.dev>
References: <59389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59389#issuecomment-483418442
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going through the draft PR, there was some discussion about [clickhouse](https://github.com/NixOS/nixpkgs/pull/56265#pullrequestreview-212624941) (which had a static data directory anyway) and [mpd](https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267020491) (with some discussion about the`dataDir` option exposed - which is why this directory's creation was moved to `tmpfiles.d` instead of `StateDirectory`.

We didn't receive any feedback on the changes proposed to the following services/modules:

 - liquidsoap
 - mesos
 - stanchion
 - rss2email
 - rabbitmq
 - nullmailer
 - codimd
 - couchdb
 - jackett
 - ipfs
 - etcd
 - influxdb
 - radarr
 - mysql-backup
 - peerflix
 - smokeping
 - mxisd
 - sonarr
 - zookeeper

Given these are pretty mechanical, and this is unstable, I tend to merge it anyway - it's very granular commits, and we can revert them individually in case of any problems.

@Infinisil, what do you think?

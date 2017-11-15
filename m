From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Wed, 15 Nov 2017 15:18:04 +0000
Message-ID: <31410.c344624359@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-344624359
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to port the old test, but I ran into some problems that I believe should be fixed out-of-the-box.
 - JMX was not enabled, because of missing `cassandra-env.sh`.
 - The Thrift interface was not enabled
 - `cqlsh`, `nodetool` are not on the system path.

Other things I've noticed:
 - Other config files are also missing in `cassandraEtc`. Makes me wonder what else will break.
 - The repair service+timer is missing. Regular repairs seem to be a necessity, but auto-scheduled repairs have not been integrated into cassandra itself yet.

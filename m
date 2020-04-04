From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.3.20 -> 10.4.10
Date: Sat, 04 Apr 2020 22:41:54 +0000
Message-ID: <74486.c609098818@nixpkgs.nixlore.dev>
In-Reply-To: <74486@nixpkgs.nixlore.dev>
References: <74486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74486#issuecomment-609098818
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin quickly skimming over the docs, what sounds relevant to us might be:

Before doing the upgrade:
 - setting `wsrep_provider_options="gcache.size=…G"` to an appropriate value
 - possibly bumping startup timeouts (?) (I assumed `mysql_upgrade` would do migrations, so why is this necessary?)

Then switching to the new nixpkgs version containing the bump.

After the switch:
 - running `mysql_upgrade --skip-write-binlog`
 - checking if everything is okay
 - setting back `wsrep_provider_options="gcache.size=…G"`  (?)

I must however admit I don't feel quite comfortable on giving any guidelines here. I don't operate any Galera Cluster at the moment, and would love to get more feedback from people using this in production.

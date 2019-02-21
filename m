From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Thu, 21 Feb 2019 11:22:04 +0000
Message-ID: <56037.c465963535@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#issuecomment-465963535
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the 1.x branch doesn't seem to be maintained upstream anymore and isn't available for download via the [official website](https://prometheus.io/download/) I'd say we remove 1.x support completely instead of making our module even more complex than it already is. People will lose their data. There is just no way around it.

My patch started as a complete removal of the prometheus 1 code as I thought there was an upgrading path from  version 1 to 2, but there isn't any (at least for the storage). I then changed the code to have it in parallel, also convinced by the fact that the only partial upgrade path suggested by the prometheus guys is to run [a non scraping version of the 1.x instance to keep historical data and sharing it with the 2.x instance](https://prometheus.io/docs/prometheus/latest/migration/#storage).

Unfortunately I now haven't so much time to spend on it, but If you want to trash the Prometheus1 configuration, a Prometheus2-only patch is much smaller and I've it running on my server. From a distribution pow I think that while I don't use prometheus 1, having a previous distribution with the 1.x configuration only and the next with the 2.x only feels like the wrong thing to do to me.

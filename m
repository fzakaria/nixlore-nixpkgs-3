From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 02 May 2019 19:14:38 +0000
Message-ID: <59179.c488796334@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-488796334
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced of the `listen_interface_prefer_ipv6` option. It only makes sense if `listen_interface` is set, too. (But having an addiitonal test for this corner-case doesn't seem right neither.) Also note the [docs](https://cassandra.apache.org/doc/latest/configuration/cassandra_config_file.html#listen-interface-prefer-ipv6): 

> If there is only one address it will be selected regardless of ipv4/ipv6.

Maybe you want to add this to the documentation to produce less surprises. In general, this option seems to have a sensible default, so I don't see the necessity to have it here.

All the rest looks very, very good to me. Thanks a lot! Tests look solid. The module itself looks cleaner. I especially appreciate the addiitonal possibility to configure JVM options.

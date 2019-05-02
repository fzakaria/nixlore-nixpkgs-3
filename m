From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 02 May 2019 22:11:57 +0000
Message-ID: <59179.c488850840@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-488850840
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not convinced of the `listen_interface_prefer_ipv6` option. It only makes sense if `listen_interface` is set, too. (But having an additional test for this corner-case doesn't seem right neither.) Also note the [docs](https://cassandra.apache.org/doc/latest/configuration/cassandra_config_file.html#listen-interface-prefer-ipv6):

Yeah okay, I removed it. Like I previously said: We don't want to include every possible config in Nix.

> This is strange. I was referring to the Cassandra docs which state that start_native_transport is true by default. Hence this option should be superfluous. BUT I just tested locally and noticed that it is indeed necessary. o_O Looks like this is a documentation bug…

I've wondered too... Yes, seems like the doc is wrong.

Thanks guys for the patience and thorough reviews :)

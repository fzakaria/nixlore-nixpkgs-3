From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 02 May 2019 18:53:45 +0000
Message-ID: <59179.c488789408@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-488789408
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yup, `start_native_transport` is enabled by default so that clients can connect to Cassandra when you `.enable = true` it. Would be confusing otherwise. See: #50954

This is strange. I was referring to the [Cassandra docs](https://cassandra.apache.org/doc/latest/configuration/cassandra_config_file.html#start-native-transport) which state that `start_native_transport` is `true` by default. Hence this option should be superfluous. BUT I just tested locally and noticed that it is indeed necessary. o_O Looks like this is a documentation bug… 

> 
> What do you think about this diff? Is the doc clearer?
> […]

Yep. This looks very good to me.

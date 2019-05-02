From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 02 May 2019 03:43:14 +0000
Message-ID: <59179.c488544265@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-488544265
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like ofBorg timed out after 30 minutes but the tests being run for only about three. On my laptops it takes 6 minutes - after all it starts a cluster with 2 nodes, breaks one and starts a third one to replace it. Cassandra has to do a lot of things.
I'm not sure what to do.

Yeah, I've seen the PR. I haven't thought about it a lot yet.
But I don't think it quite fully applies to Cassandra because here we use two config files, many optional systemd units and lots of environment variables.
I did add some more options which are needed/recommend for a minimal Cassandra cluster - I don't have the intention of adding all of the *hundreds* of supported options. See: 16dda79 (I should probably add an URL of the [docs](https://docs.datastax.com/en/cassandra/3.0/cassandra/configuration/configCassandra_yaml.html#configCassandra_yaml__QuickStartProps))

I split it up into different commits on purpose so that it's exactly clear what each of them does. Otherwise any reviewer would be terribly overwhelmed.

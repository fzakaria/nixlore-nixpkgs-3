From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Mon, 27 Nov 2017 08:30:13 +0000
Message-ID: <31410.c347110747@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-347110747
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't find the time to push this any further earlier. I just pushed a simplistic test which already revealed a few problems. Do I have to plug in this test anywhere else?

@roberth `cassandra-env.sh` from the original package is now symlinked into `cassandraEtc`. Should we add a configuration option to overwrite this?

Should `cqlsh` and `nodetool` really go into `PATH` automatically? You can simply achieve the same by adding the package to `environment.systemPackages`. Is there some kind of policy on how these things are approached?

@disassembler I'm willing to clean up the commit history before this get merged. Should I do this in this branch and do a forced push or open a new pull request?

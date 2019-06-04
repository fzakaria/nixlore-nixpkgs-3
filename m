From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Tue, 04 Jun 2019 17:04:18 +0000
Message-ID: <49866.c498758646@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-498758646
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot as @lordcirth noted, mimic is a LTS and thus there is value to ensure that this PR gets merged first. Mainly because it comes with some needed "upgrades" to the service module, in my own opinion at least, and secondly because its more or less done.

"The only thing" that needs to be fixed iirc is the dashboard plugin. The problem there is that they are using an embedded python interprenter, which they instrument through the CPython API. This means that our munging with env vars and so, to get stuff to find the relevant python env for it, doesn't have any effect.
This in turn results in the env being lost between the loading of a module and executing it, which leads to the dashboard plugins usage of cherrypy failing because it cannot find the .egg file to do a version check that enables some monkeypatching on very old versions of cherrypy.

With that said, in 14.2 they have refactored the dashboard plugin to be its own thing, and thus isn't "a part of" standard ceph anymore so I would suggest that minor work should be done with this PR to get it to 13.2.6. Potentially using the sledgehammer approach that @srhb found in https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-469406445

Work should then be done to get us up to using python3 and potentially 14.2.x (might be possible in the same PR, I haven't scrutinized the changes between 13 and 14).

Edit:
If we focus to get this to 13.2.6 and getting it merged, then there might be time to take the "should we have both LTS and latest ceph or just one of them" discussion.
I can see a value of having both, and hopefully they won't do any more major overhauls to the build-system that makes having both versions a nightmare to maintain.

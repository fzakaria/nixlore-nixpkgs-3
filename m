From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python packages.fluidasserts
Date: Sat, 16 May 2020 23:23:42 +0000
Message-ID: <80828.c629718800@nixpkgs.nixlore.dev>
In-Reply-To: <80828@nixpkgs.nixlore.dev>
References: <80828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80828#issuecomment-629718800
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamadorueda In this PR, you introduced graphql-core and graphql-server-core. These packages depend on the rx package. I am upgrading the rx package as a part of my PR (#71166). graphql-core has a release (3.1.0) which is compatible with rx version 3, but graphql-server-core does not yet have a release which is compatible. With my unmerged PR, the graphql-core (and thus the graphql-server-core) builds are broken.

I don't see any use of graphql-server-core or graphql-core in this PR. fluidasserts doesn't seem to depend on these packages.

I see a few options:

1. upgrade rx from 1.6 to 3.0; upgrade graphql-core to 3.1.0; upgrade graphql-server-core to an unreleased version
2. upgrade rx from 1.6 to 3.0; upgrade graphql-core to 3.1.0; delete graphql-server-core
3. upgrade rx from 1.6 to 3.0; delete graphql-core; delete graphql-server-core
4. add rx 3.0 along-side rx 1.6; have graphql-core use rx 1.6 and have twitch-python use rx 3.0

Let me know what you recommend. I am leaning toward option 2.

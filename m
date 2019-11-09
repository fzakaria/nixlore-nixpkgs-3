From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: add pg_query
Date: Sat, 09 Nov 2019 15:49:11 +0000
Message-ID: <72967.c552111949@nixpkgs.nixlore.dev>
In-Reply-To: <72967@nixpkgs.nixlore.dev>
References: <72967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72967#issuecomment-552111949
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, for now I only wanted to get pghero to work. The best solution I think would be to allow easier repacking of the `.gem` before installation, so we could add the tarball in the gem.
https://github.com/lfittl/pg_query/blob/master/ext/pg_query/extconf.rb#L13 does a check whether the tarball exists already, and I've seen this pattern increasingly in native extensions, but right now I can't find a good way to take advantage of it.

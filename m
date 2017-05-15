From: "dtulig" <dtulig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elasticsearch: 1.9.0 -> 2.4.1
Date: Mon, 15 May 2017 14:57:03 +0000
Message-ID: <25786.c301501044@nixpkgs.nixlore.dev>
In-Reply-To: <25786@nixpkgs.nixlore.dev>
References: <25786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25786#issuecomment-301501044
X-GitHub-Login: dtulig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One consideration to keep in mind before removing it is the python elastic search library tracks the elastic search versions. It would be reasonable to keep the latest `pyelasticsearch_1`, `pyelasticsearch_2`, `pyelasticsearch_5` available, with a default, `pyelasticsearch`, on the most recent stable elasticsearch version (in this case, that appears to be 5) or the primary nixpkgs supported elasticsearch (perhaps 2.x?). Nixpkgs has `elasticsearch` for 1.x and `elasticsearch2` for 2.x.

That said, I'm not attached to keeping 1.x around so if others feel strongly about keeping a single version I'm ok with that.

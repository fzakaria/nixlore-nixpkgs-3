From: "mbr" <mbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage: schema upgrade
Date: Mon, 23 Aug 2021 17:54:06 +0000
Message-ID: <75275.c903985606@nixpkgs.nixlore.dev>
In-Reply-To: <75275@nixpkgs.nixlore.dev>
References: <75275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75275#issuecomment-903985606
X-GitHub-Login: mbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I presume that is wrong right there. The entrypoint is not a list:

That turned out to be correct, thank you!

`docker` will happily accept a string as an entrypoint, but `podman` insists on a list at the same point. Changing the `Entrypoint` from `"foo"` to `[ "foo" ]` worked like a charm.

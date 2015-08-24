From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: 20140306 -> git-2015-06-29
Date: Mon, 24 Aug 2015 06:32:55 +0000
Message-ID: <9410.c134059570@nixpkgs.nixlore.dev>
In-Reply-To: <9410@nixpkgs.nixlore.dev>
References: <9410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9410#issuecomment-134059570
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that the `PLAN9` environment variable is defined in `buildPhase` and used in `configurePhase` is very suspicious (it should be defined before it is used).

If you end up using the generic builder, why don’t you just remove the `builder.sh` file and put the phase definitions in `default.nix`?

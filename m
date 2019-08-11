From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: fix quoted queries
Date: Sun, 11 Aug 2019 20:06:46 +0000
Message-ID: <66401.c520256384@nixpkgs.nixlore.dev>
In-Reply-To: <66401@nixpkgs.nixlore.dev>
References: <66401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66401#issuecomment-520256384
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think just nobody used the irregular naming that would require the usage of quotes so I probably nobody would be affected by it since even if they escaped it before it would've resulted in a bad query.

`datname = '${database}'` -> `datname = '"foo.bar"'`

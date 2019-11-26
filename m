From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chef-dk is broken and missing some utils
Date: Tue, 26 Nov 2019 06:57:01 +0000
Message-ID: <70171.c558489092@nixpkgs.nixlore.dev>
In-Reply-To: <70171@nixpkgs.nixlore.dev>
References: <70171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70171#issuecomment-558489092
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericnorris Interesting find!

Just changing `pname` to `name` makes it work as well, even without adding a version to the end of it.

I tried keeping `pname` and adding a separate `version` attribute but no such luck.

There's something odd going on with `bundlerEnv` I'd say.

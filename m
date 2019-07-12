From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop starts and just displays "Riot is misconfigured"
Date: Fri, 12 Jul 2019 19:40:40 +0000
Message-ID: <64543.c511009388@nixpkgs.nixlore.dev>
In-Reply-To: <64543@nixpkgs.nixlore.dev>
References: <64543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64543#issuecomment-511009388
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc: @pacien any ideas? I looked to see if maybe riot-web used to ship a config.json, but as many as 6 months ago, it was just providing the sample config file.

It's probably due to upstream change: https://github.com/vector-im/riot-web/pull/9496.

It seems that we now have to copy `config.sample.json` to `config.json` if there's no user-specified configuration in `riot-web.nix`.

~~We should perhaps also accept a `conf` parameter in `riot-desktop.nix` as well and pass it to `riot-web`.~~
Never mind, it's just simpler to pass the custom riot-web as a parameter.

> I have no idea what is going on with this package definition, in particular, the fact that it seems to ship its own copy? variant? of yarn2nix

`yarn2nix` has been removed from nixpkgs and this package was the only one making use of it, so we vendored it.

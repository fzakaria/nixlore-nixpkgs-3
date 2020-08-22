From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: Add overrideAttrs attribute aliasing overridePythonAttrs
Date: Sat, 22 Aug 2020 18:00:20 +0000
Message-ID: <82772.c678672248@nixpkgs.nixlore.dev>
In-Reply-To: <82772@nixpkgs.nixlore.dev>
References: <82772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82772#issuecomment-678672248
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about this, because we already have a bunch of override mechanisms which all work slightly differently. And by doing this it gets even more complex because it mixes ones name with anothers behavior. But then again, python packages accept pretty much all arguments of `mkDerivation` and juts forward them, so `.overrideAttrs` would mostly still behave the same for `mkDerivation` argument overrides. But still, I feel like this is going in the wrong direction of mixing concepts.

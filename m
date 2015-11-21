From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Sat, 21 Nov 2015 19:50:54 +0000
Message-ID: <11001.c158677358@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-158677358
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a huge difference between an impure path in the store and an impurity in the system itself. If I have a build farm set up, how can I guarantee that the machine used to build the profile is the same as the one used to build the resultant derivation? I can't. If `pre-build-hook` needs to be improved, let's improve it, if we need some different _principled_ way of ensuring this impurity is localized, let's implement it, but doing it this way breaks nix.

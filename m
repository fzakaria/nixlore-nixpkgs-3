From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sat, 22 May 2021 18:43:05 +0000
Message-ID: <54707.c846448165@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-846448165
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One idea would be to have hydra calculate the size of the build folder just before deleting it and have it store it somewhere

This would be useful to quickly aggregate build space required for a lot of packages and the big ones could be annotated.

Doing it without changing the derivation should be possible with a patch to nix or hydra.

Then another patch for nix, possibly through the existing features system. For example "16gb-build-space" or similar. This could be dynamically generated for the local host based on the actual space on /tmp free

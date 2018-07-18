From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add missing version numbers
Date: Wed, 18 Jul 2018 15:53:07 +0000
Message-ID: <43717.c405981183@nixpkgs.nixlore.dev>
In-Reply-To: <43717@nixpkgs.nixlore.dev>
References: <43717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43717#issuecomment-405981183
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops yeah I was using an older nixpkgs checkout to generate the list.

I've removed the setup hooks (see 74042ecc921956fa889ac4fa54a5898afcf8c92c). I'm not sure if nix-prefetch-* should be left out though. At least lots of people will install it directly into their environment and might be surprised when ```nix-env -u nix-prefetch-git``` doesn't update for them (even when it has been modified).

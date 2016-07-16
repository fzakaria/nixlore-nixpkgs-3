From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Sat, 16 Jul 2016 23:51:43 +0000
Message-ID: <16730.c233157189@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-233157189
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Thank you!
I cleaned up the commit and switched `symlinkJoin` for `buildEnv` so there should be no need for `lndir`.

But `nix-build '<nixos/release.nix>' -A tests.installer.simple` fails with some random `anonymous function at /tmp/foo called without required argument 'bar'` that seems unrelated.

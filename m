From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 3.9.0 -> 3.9.6, split package
Date: Tue, 21 Jun 2016 12:27:10 +0000
Message-ID: <16389.c227424261@nixpkgs.nixlore.dev>
In-Reply-To: <16389@nixpkgs.nixlore.dev>
References: <16389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16389#issuecomment-227424261
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated patch now using moveToOuptut on bin/wolfssl-config rather than deleting it. Because there is nothing else in $out besides this file, moveToOutput ends up removing $out itself causing the build to fail. Possibly moveToOutput could be fixed not to do so, but there wasn't an obvious way to do this, and since this situation is pretty rare anyway, I've simply decided to do a quick `mkdir -p $out` as well in the post-install phase.

Is this an acceptable approach?

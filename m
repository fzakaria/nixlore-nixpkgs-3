From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sat, 25 Apr 2020 13:13:51 +0000
Message-ID: <85862.c619377962@nixpkgs.nixlore.dev>
In-Reply-To: <85862@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#issuecomment-619377962
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was 6d046e1079601c38540d5eb67ce913632898605b reverted? OpenResty is a distribution of nginx with additional patches and modules; keeping the derivations wholly separate will lead to code duplication and drift between the two, making maintenance harder.

If they're going to be separate then the third-party module functionality should at least be ported over to the OpenResty derivation; with the revert, there's no way to e.g. use OpenResty with the brotli module. But I don't see the benefit at all currently.

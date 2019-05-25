From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard service: allow empty interfaces
Date: Sat, 25 May 2019 12:00:57 +0000
Message-ID: <61743.c495912716@nixpkgs.nixlore.dev>
In-Reply-To: <61743@nixpkgs.nixlore.dev>
References: <61743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61743#issuecomment-495912716
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhhh, didn't know about this module. Long term I think we obviously should leave only one method of doing things. I see `wg-quick` was added in abf60791e2bd274d39e0f18def46795798f9aefd because existing wireguard support didn't cover all needed cases. Perhaps we should start deprecating one of them for the next release.

I see `wg-quick` has a quirk of having to set `networking.firewall.checkReversePath = false` but otherwise it's more feature-rich than `wireguard`. I propose this: reimplement `networking.wireguard` via wg-quick saving backwards compatibility but copying features and code from the wg-quick module. Then deprecate `networking.wg-quick` as I think `networking.wireguard` is more well-known.

Anyway, out of scope of this PR ;)

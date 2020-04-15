From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: globally install rss2email
Date: Wed, 15 Apr 2020 23:01:40 +0000
Message-ID: <85316.c614321884@nixpkgs.nixlore.dev>
In-Reply-To: <85316@nixpkgs.nixlore.dev>
References: <85316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85316#issuecomment-614321884
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm… The `r2e` that would be in `$PATH` would have no link whatsoever with the one enabled by the service as far as I remember, so it would sound like a footgun, but the manpage *is* a point.

Do you think it'd be reasonable to split the `rss2email` derivation to have `rss2email.man`, and only include the `.man` in `systemPackages`? This way it wouldn't be as much of a trap

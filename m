From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] gxi: init at 0.5.5
Date: Mon, 18 Mar 2019 22:55:57 +0000
Message-ID: <57878.c474132655@nixpkgs.nixlore.dev>
In-Reply-To: <57878@nixpkgs.nixlore.dev>
References: <57878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57878#issuecomment-474132655
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I noticed that problem. I'm setting DESTDIR precisely because the meson postinstall script was failing otherwise. Still no clue why, it wouldn't print out anything...

This was just a mostly clueless attempt at packaging gxi so I don't have to use atom. Anyway this does set up xi-syntect-plugin. Your setup seems to allow for much better sharing of derivations down the line though so I'd probably prefer that route. Would be nice to be able to use a shared LSP plugin installation for all xi frontends. Plugins and frontends AFAIK *should not* be tied to any specific core version, but until 1.0 there are of course no guarantees about that.

TIL about NUR. I guess I'll just close this until we figure out a proper clean setup...

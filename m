From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Add PHP section to index
Date: Thu, 30 Apr 2020 21:40:48 +0000
Message-ID: <86401.r403897300@nixpkgs.nixlore.dev>
In-Reply-To: <86401@nixpkgs.nixlore.dev>
References: <86401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86401#pullrequestreview-403897300
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The approach is right since the `.md`-files are converted to docbook using `pandoc` first.

However, `nix-build doc/` is breaking with this change due to a XML-id collision: `python.section.md` and `php.section.md` have a `User guide`-headline which is transformed into an `xml:id` named `user-guide` (twice).

It may be possible to work around this in `pandoc` (in `doc/Makefile`) using `--id-prefix`, the easier fix would be however to replace the `User guide`-headline in `php.section.md` by something else I guess.

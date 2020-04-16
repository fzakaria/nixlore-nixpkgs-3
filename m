From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: globally install rss2email
Date: Thu, 16 Apr 2020 13:42:43 +0000
Message-ID: <85316.c614660937@nixpkgs.nixlore.dev>
In-Reply-To: <85316@nixpkgs.nixlore.dev>
References: <85316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85316#issuecomment-614660937
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Léo Gaspard <notifications@github.com> writes:

> Indeed, what I mean is doing `r2e run` won't actually run `rss2email`,
> because it'd operate as a different user -- so the `r2e` in `$PATH`
> would have no way to interoperate with the `services.rss2email` module
> -- contrarily to what I usually see with modules that make available
> something in `systemPackages`

I don't find that surprising at all.  I've seen lots of modules that
install packages globally in a similar style.  I'd be more surprised if
rss2email _was_ some magic program for interacting with the service, to
be honest -- I'd expect that to be rss2emailctl or something.

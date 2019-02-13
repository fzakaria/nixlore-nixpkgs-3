From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Wed, 13 Feb 2019 14:54:05 +0000
Message-ID: <53672.c463228529@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-463228529
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.20.8 maybe has this behavior now too, maybe?

Anyway I did the obvious thing and patched `BINPRM_BUF_SIZE` and things
are good again--at least as long as I don't use non-NixOS machines or
something :P.

https://github.com/dtzWill/nixpkgs/commit/8dc14c61b9c414fdbfea7080a6da0c9221c8b07e
and parent (apologies).

Not suggesting nixpkgs should adopt this but thought I'd share in case
others found things acting strange after a recent update as well ;).

On Sat, 02 Feb 2019 15:30:26 -0800, aszlig <notifications@github.com> wrote:
> I also think this could break more than just our use case, because while the hashbang is truncated by `BINPRM_BUF_SIZE`. There is a reason why Perl [parses the hashbang and `execve()s` itself](https://perl5.git.perl.org/perl.git/blob/04db542212fdad3a62f13afe741c99028f4bf799:/toke.c#l5524), so that multiple arguments are possible and the length limitation doesn't affect it, so I guess it's expected behavior even on other Unices.
>
> So even if our bug report doesn't get noticed, I'd suspect that this change will get reverted eventually, hopefully before 5.0 gets its final release.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-460008609Non-text part: text/html

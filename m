From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: abcde missing Perl dependencies
Date: Thu, 30 Aug 2018 18:10:29 +0000
Message-ID: <41789.c417415422@nixpkgs.nixlore.dev>
In-Reply-To: <41789@nixpkgs.nixlore.dev>
References: <41789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41789#issuecomment-417415422
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing this problem too. Even without a CD drive, you should be able to reproduce simply by running `abcde-musicbrainz-tool`. This is an auxiliary program invoked by `abcde`, a wrapped Perl script that will immediately attempt to import the module in question:

```perl
use WebService::MusicBrainz::Release;
```

and fail as described.

I have been able to get partway there by manually prefixing with a PERL5LIB environment variable:

```
PERL5LIB=/nix/store/lvqmkg234gm5w7w2diwnxwagc16wf7zg-perl-WebService-MusicBrainz-0.93/lib/perl5/site_perl abcde-musicbrainz-tool
```

That invocation dies with

```
Can't locate MusicBrainz/DiscID.pm
```

and then presumably I can go find that and add it to the manual PERL5LIB, but now I'm chasing all the dependencies manually.

There's no `perlWithPackages` though, right? I don't know how to refer to a Perl that has all required dependencies.

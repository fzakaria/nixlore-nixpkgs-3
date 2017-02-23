From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Thu, 23 Feb 2017 15:54:58 +0000
Message-ID: <23080.c282031702@nixpkgs.nixlore.dev>
In-Reply-To: <23080@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#issuecomment-282031702
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like my initial attempt at packaging this was pretty naive, but the binary worked surprisingly well all things considered.

I have included all the libraries and am using fetchFromGitHub now, but I am a bit stumped on a library path issue. When I try and run some of the executables I get the following:

Can't locate Linode/CLI.pm in `@INC` (you may need to install the Linode::CLI module) (`@INC` contains: /nix/store/lxyzi71fzqy7av2fs4n65286cbiibwcd-perl-linode-cli-1.4.7/bin/lib /nix/store/8svnbpw903za1imxn73fxyjql6hvviz6-perl-5.22.2/lib/perl5/site_perl/5.22.2/darwin-2level /nix/store/8svnbpw903za1imxn73fxyjql6hvviz6-perl-5.22.2/lib/perl5/site_perl/5.22.2 /nix/store/8svnbpw903za1imxn73fxyjql6hvviz6-perl-5.22.2/lib/perl5/5.22.2/darwin-2level /nix/store/8svnbpw903za1imxn73fxyjql6hvviz6-perl-5.22.2/lib/perl5/5.22.2 .) at result/bin/linode-account line 13.
BEGIN failed--compilation aborted at result/bin/linode-account line 13.

I am not terribly familiar with Perl so I am not sure how the `@INC` variable is defined, or how to modify it in a Nix expression. Any advice? I have taken a look through some other Perl packages and tried modifying `$PERL5LIB` but it didn't seem to have any effect.

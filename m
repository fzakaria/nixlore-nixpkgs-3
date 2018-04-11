From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Wed, 11 Apr 2018 11:07:35 +0000
Message-ID: <38636.c380414258@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-380414258
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, Thanks @peti for reverting in the meantime. It worked on NixOS because of PERL5LIB var that was set, referencing the installed git.

To reproduce, I had to call `PREL5LIB= nix run -f https://github.com/NixOS/nixpkgs/archive/1cdcc19218a45f460d9e13bc930f271ed81b5fa7.tar.gz git -c git -C /tmp/foo add -p`. There should really be a --pure flag to nix run.

The issue is that git moved to a handwritten perl install, and moved the default install path in the meantime. I decided to install perl files to the old location (`lib/perl5/site_perl`) because this will avoid breaking packages that depend on Git.pm in that location.

@LnL7 I was able to reproduce your bug and fix it, but would you mind testing this again ?

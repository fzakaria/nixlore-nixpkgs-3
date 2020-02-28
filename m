From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] Phabricator
Date: Fri, 28 Feb 2020 09:19:00 +0000
Message-ID: <81169.c592424073@nixpkgs.nixlore.dev>
In-Reply-To: <81169@nixpkgs.nixlore.dev>
References: <81169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81169#issuecomment-592424073
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine @aanderse I'm no longer maintaining Phabricator installation.

From my experience the worst part about Phabricator are:
- absence of "stable" releases, they advocate using `master` branch and update regularly. This makes a maintenance burden for Nix
- they regularly do database migrations, this adds quite a lot of state mgmt, and prohibits rollbacks. Which is bad for Nix as well
- they don't have (or didn't have) conf files

Here's my module - https://gist.github.com/danbst/0580293476b963755e359e0aa7e9eac5

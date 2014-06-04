From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not figure out user name in building nix itself (1.6.1 and 1.7)
Date: Wed, 04 Jun 2014 14:22:32 +0000
Message-ID: <2825.c45096600@nixpkgs.nixlore.dev>
In-Reply-To: <2825@nixpkgs.nixlore.dev>
References: <2825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2825#issuecomment-45096600
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We _are_ using $USER:
```
my $userName = getpwuid($<) || $ENV{"USER"} or die "cannot figure out user name";
```

From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some user services have undeclared dependencies on X
Date: Sun, 12 Feb 2017 01:39:03 +0000
Message-ID: <22670.c279189583@nixpkgs.nixlore.dev>
In-Reply-To: <22670@nixpkgs.nixlore.dev>
References: <22670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22670#issuecomment-279189583
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz the problem with ```wantedBy = [ "default.target" ];``` is that a user instance spawned for root would also trigger the running of redshift which we do not want.

Have you done any work on converting the DE's to run via proper systemd targets?

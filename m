From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow nix-env -i to be interrupted using Control-C
Date: Wed, 05 Nov 2014 15:31:17 +0000
Message-ID: <2608.c61824764@nixpkgs.nixlore.dev>
In-Reply-To: <2608@nixpkgs.nixlore.dev>
References: <2608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2608#issuecomment-61824764
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix already uses PR_SET_PDEATHSIG for things like substituters, but not for builders because PR_SET_PDEATHSIG is not recursive (it doesn't kill process trees). And of course it only works on Linux.

Builders are run in their own process group so that all processes in the group can be killed at the same time.

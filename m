From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixpkgs: Begin moving to buildSystem parameter, away from crossSystem
Date: Wed, 21 Nov 2018 18:55:30 +0000
Message-ID: <50875.c440774227@nixpkgs.nixlore.dev>
In-Reply-To: <50875@nixpkgs.nixlore.dev>
References: <50875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50875#issuecomment-440774227
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that! I was going to post a comment but didn’t have time to explain the full reasoning. Basically:

- buildSystem should be the same thing as localSystem. Renames are fine but this pr seems to treat them differently.
- hostSystem is such a loaded term that I want to avoid using. “Host” in some contexts is what in Nixpkgs we thing of as “build”. It’s the legacy of autoconf naming.
- defaulting to null produces too many conditionals IMO. The defaults that i would like would be:
  - localSystem is the system nix autodetects
  - crossSystem == localSystem in native builds

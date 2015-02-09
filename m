From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Some cc-wrapper changes to better support darwin and clang
Date: Mon, 09 Feb 2015 00:58:19 +0000
Message-ID: <6237.c73443989@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237#issuecomment-73443989
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I think one benefit of staging is that it can accumulate stdenv changes wheres the individual PRs each correspond to one change. E.g. my libiconv PR and this one will both force a mass-rebuild so staging could be building the results of applying both. Starting individual jobsets doesn't help here unless we base one PR off of the other.

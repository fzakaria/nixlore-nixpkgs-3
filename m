From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Thu, 24 Oct 2019 12:58:53 +0000
Message-ID: <71291.c545905735@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-545905735
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm kind of puzzled by those ofborg errors. I tried to reproduce that locally on my machine and did not manage to trigger any of those.

>  boulder and pebble could be better located under pkgs/tools/security rather than pkgs/tools/admin

`certbot` is currently stored in `pkgs/tools/admin`, I stored both `boulder` and `pebble` there out of consistency.

This PR adds both the pebble and the boulder derivation to `pkgs`. Since we do not provide any service other than the acme test for both of those, I think we should drop the one we decide not to use (be it `pebble` or `boulder`). 

I'll wait for azlig's decision - is this pebble-based test good enough or should we rollback and fix the boulder one - to drop the useless commit.

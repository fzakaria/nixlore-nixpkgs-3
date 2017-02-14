From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Tue, 14 Feb 2017 11:06:56 +0000
Message-ID: <18995.c279678036@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-279678036
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note if this is not clear, `-D_FORTIFY_SOURCE=2` needs at least `-O2` to work, but yes generally `-O3` should not be overwritten. But I don't think we should not stop adding the `-O2` if we see a lower optimisation level or `-g` because that will remove the hardening on all derivations that have a broken build environment and that are exactly those that need hardening more than others.

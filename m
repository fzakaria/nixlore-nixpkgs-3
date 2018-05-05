From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Sat, 05 May 2018 21:26:11 +0000
Message-ID: <40013.c386836109@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-386836109
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is on macOS or BSD? ARG_MAX is ridiculously high on Linux so I definitely hope we aren't hitting it there.

Anyway, we can probably get rid of duplicate flags in cc-wrapper.sh - but the root problem is probably something else. Probably we are duplicating LDFLAGS somewhere.

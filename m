From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Wed, 30 Mar 2016 17:19:26 +0000
Message-ID: <13042.c203536503@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-203536503
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress on this; now at https://github.com/dezgeg/nixpkgs/tree/pr-aarch64. The one big problem that I've run into is that many packages that come with pre-generated autotools files have been built with such obsolete versions that their `config.sub` and `config.guess` don't know how to deal with Aarch64. I've now added a stdenv hook (for now enabled only on Aarch64) to update all such files with new upstream ones, which so far seems to work well.

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-modules/generated: regen for formatting, luv -> 1.28
Date: Thu, 16 May 2019 16:17:43 +0000
Message-ID: <61561.c493135111@nixpkgs.nixlore.dev>
In-Reply-To: <61561@nixpkgs.nixlore.dev>
References: <61561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61561#issuecomment-493135111
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it appears there are bundled copies of `libuv` that are used instead of our provided system version-- favoring a statically linked variant but AFAICT it doesn't look for a provided copy by default regardless.

I've pushed a commit that addresses this (and ensures our system copy is what is used), but not especially fond of where that ended up.

Suggestions/thoughts?

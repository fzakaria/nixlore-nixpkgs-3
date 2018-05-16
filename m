From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: add doHpack (defaults to false)
Date: Wed, 16 May 2018 16:15:18 +0000
Message-ID: <40557.r120715035@nixpkgs.nixlore.dev>
In-Reply-To: <40557@nixpkgs.nixlore.dev>
References: <40557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40557#pullrequestreview-120715035
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a fan of this addition. I am not aware of any single package in Nixpkgs that actually needs this feature, and user packages that do need it can easily achieve this functionality by calling `hpack` in the `preConfigure` hook. Therefore. I'd rather not add this feature to our generic builder.

I would prefer to have this feature as a re-usable combinator function in `haskell.lib`.

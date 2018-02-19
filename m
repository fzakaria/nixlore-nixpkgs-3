From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Mon, 19 Feb 2018 15:34:49 +0000
Message-ID: <35075.c366727740@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#issuecomment-366727740
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You see, I just wanted the first two commits. But `manual` build then fails because `src.meta` fails for the unlazy `fetchurl` which breaks `meta` of `platformTools` which is used to generate documentation. So I started fixing that and got where I'm now. Of course, I can just hack around it, but I prefer to waste some time now experimenting, that waste some time later hacking around the hacks.

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: provide plugins for 0.10
Date: Wed, 30 Aug 2017 16:27:51 +0000
Message-ID: <28729.c326045242@nixpkgs.nixlore.dev>
In-Reply-To: <28729@nixpkgs.nixlore.dev>
References: <28729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28729#issuecomment-326045242
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy @zimbatm any thoughts on how to handle the `override*` cleanly here? I want this stuff to stack naturally, but the most obvious way to do that would also cause TF to recompile whenever changing plugins and that seems shitty. I can add special handling for `overrideAttrs` and `override` to shuffle around the composition order a bit (so that `withPlugins` can still be overridden as usual and it composes nicely) but it feels messy.

Otherwise I think this is ready.

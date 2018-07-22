From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Deprecate packageOverrides
Date: Sun, 22 Jul 2018 20:10:41 +0000
Message-ID: <43560.c406893271@nixpkgs.nixlore.dev>
In-Reply-To: <43560@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560#issuecomment-406893271
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One valid objection to overlays in general, voiced by @grahamc on IRC, summarised by me (see https://logs.nix.samueldr.com/nixos-chat/2018-07-16#1380939 for what he wrote himself):

Overlays invariably work in the scope of all of nixpkgs, and can thus have wide-reaching, potentially undesirable effects. In addition, the composability encourages mixing and matching overlays from arbitrary sources, while an individually curated `packageOverrides` function forces a user to define what modifications are applied to nixpkgs more precisely.
`</attempt-at-paraphrasing-graham>`

Personally I think that in practice this isn't much of an issue — poor-quality overlays aren't *too* likely to become popular I suspect, and malicious individual packages can do just as much damage as a malicious overlay.

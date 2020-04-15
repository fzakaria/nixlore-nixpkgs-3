From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Wed, 15 Apr 2020 20:13:52 +0000
Message-ID: <84826.c614256974@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-614256974
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for bringing this up!

I have had PRs rejected before because of `buildRustPackage`  (which is the `rust` equivalent of `buildGoModule`)   but `rust` has the added downside there seems to be no good alternative (there isn't a vetted `2nix` tool yet). I would really like an official stance on this as it's hindering packaging of certain applications that I'd love to package but they've been simply blocked by the fact " This uses Fixed output derivations, you can't merge it" or on the other hand "your x2nix tool generates too many nix files, which is slow, you can't merge it"

https://github.com/NixOS/nixpkgs/pull/68702#discussion_r333258482


I've also had PRs rejected for doing the opposite (In this case it was a Node project):

https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433599774


So far this split with no clear decision about fixed-output derivations and `2nix` tools is rather frustrating as a contributor

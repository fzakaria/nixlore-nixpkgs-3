From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 04:25:59 +0000
Message-ID: <15095.c216103165@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216103165
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another observation while I'm at it, though this is slightly off topic and not holding this PR back:

At a later time, we could transition `mkDerivation` to take a function that receives its fixpoint. This would allow us to define a similar `extend` on derivations, where `extend` would give us something like `overrideDerivation`, only it could behave a lot better, while still allowing for chaining `override`.

We could slowly transition by having `mkDerivation` use `builtins.isFunction` to discern wether it's just an attrset or a function expecting its fixpoint.

I think this reaffirms my decision on the naming, `override` vs `extend`.

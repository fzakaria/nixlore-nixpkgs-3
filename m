From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 08:12:16 +0000
Message-ID: <7681.c98624634@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98624634
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, making the propagated dependencies more precise, perhaps. But it's another departure from the usual behavior, so we might hit some new bugs in packages (their configure+build systems).

I expect we may have to be careful about what these things do during stdenv bootstrapping. Off the top of my head, I don't see any other case where we might want to "change dependencies" in a similar way (and `replaceDependency` should be fine with this).

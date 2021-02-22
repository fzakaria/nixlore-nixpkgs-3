From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Force `doCheck` to be false when we are cross compiling
Date: Mon, 22 Feb 2021 03:24:35 +0000
Message-ID: <33603.c783039252@nixpkgs.nixlore.dev>
In-Reply-To: <33603@nixpkgs.nixlore.dev>
References: <33603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33603#issuecomment-783039252
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be reasonable to add a trapdoor so one can still use a checkPhase when cross-compiling? Currently there's no way to check cross-compiled packages - you have to put the check in some other phase because doCheck is impossible to enable. I think there should be an "I know what I'm doing" flag so one can write an idiomatic check phase, which will at least run some cross-friendly sanity checks.

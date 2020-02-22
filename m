From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix R
Date: Sat, 22 Feb 2020 20:34:53 +0000
Message-ID: <80759.c589995719@nixpkgs.nixlore.dev>
In-Reply-To: <80759@nixpkgs.nixlore.dev>
References: <80759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80759#issuecomment-589995719
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know R, but I think it's a bug that on aarch64 that there are no warnings. Asking for `2^64 %% 3` is nonsensical as at this point it's not possible to represent integers with double floating point numbers (you can only do that up to 2^53 - 1).

The results are "correct" if you check them with an infinite precision integers, but this is misleading as at this point you cannot know whether the value was actually supposed to be `2^64` or say, `2^64+1` - both are identical for double floating points.

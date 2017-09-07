From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: fixed-output derivation to avoid rebuilds
Date: Thu, 07 Sep 2017 15:52:13 +0000
Message-ID: <29030.c327842350@nixpkgs.nixlore.dev>
In-Reply-To: <29030@nixpkgs.nixlore.dev>
References: <29030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29030#issuecomment-327842350
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can be done with one hash, if buildCommand moved to postFetch of fetchurl/fetchzip (see examples in data/fonts directory).

But that hash won't correspond to upstream source hash (right?). So it becomes more difficult to verify that the source we have is the exact same source upstream provides.

I think I'm -1 on this pattern. I think it's premature optimization. (At least in the form used in this PR.)

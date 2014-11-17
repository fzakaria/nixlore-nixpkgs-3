From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Provide GIT_SSL_CAINFO if missing
Date: Mon, 17 Nov 2014 08:12:17 +0000
Message-ID: <4440.c63271641@nixpkgs.nixlore.dev>
In-Reply-To: <4440@nixpkgs.nixlore.dev>
References: <4440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-63271641
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've had a wrapper before and it _did_ break git-annex (and possibly other tools). See 1849840aa3d967ea9b943d79a7b56860570fd28a (reverted in 78e5e556ccea2ba6bb0a421b8a770b6296eb6915) and 88b5578a579ca7eefc8ac5507f9a5be3cc3684ca (reverted in 92082524a96f74f356fe821608ed48ef04f9bc2d). This has been tried before ...

I am pretty sure it's possible to wrap git in a way that plays nicely with its internal assumptions, but just calling `wrapProgram` doesn't do the trick.

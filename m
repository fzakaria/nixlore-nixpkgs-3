From: "nkpart" <nkpart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.glmnet: Add missing dependency
Date: Tue, 05 Nov 2019 07:12:32 +0000
Message-ID: <72389.c549693377@nixpkgs.nixlore.dev>
In-Reply-To: <72389@nixpkgs.nixlore.dev>
References: <72389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72389#issuecomment-549693377
X-GitHub-Login: nkpart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a bit more playing with the rPackages on Darwin, and I've realised this fix is only necessary on that platform. `rPackages.glmnet` works fine on linux using Nixpkgs master.

I can't see any "prior art" which adds iconv for Darwin only, so not sure if that's the right thing to do.

This kind of fix is also needed for `rPackages.lars` as well, and so there might be a bunch more.

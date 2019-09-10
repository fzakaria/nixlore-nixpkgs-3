From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix wine
Date: Tue, 10 Sep 2019 05:59:52 +0000
Message-ID: <68397.c529783313@nixpkgs.nixlore.dev>
In-Reply-To: <68397@nixpkgs.nixlore.dev>
References: <68397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68397#issuecomment-529783313
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a corresponding PR against `master` branch? Stable branches are effectively discarded at EOL, so typical workflow is to fix things in `master` then backport (fixing Wine build on a platform which already has some conditionals does look like a thing we normally backport); also to the upcoming release branch.

OfBorg shows 0 rebuilds on Darwin — does this mean you have kept the broken-on-Darwin flag on (probably you are using «allow unsupported platforms» in your local configuration)?

I guess we are not as careful about avoiding no-op Linux rebuilds nowadays.

From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Wed, 01 Jun 2016 10:49:30 +0000
Message-ID: <15862.c222958087@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-222958087
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very :-1: on changing nginx defaults this way. I've already reverted a similar change https://github.com/NixOS/nixpkgs/pull/9693 and you can see how already these two PRs really differ a lot.

There are a lot of assumptions in here, for example that you'll be serving everything through HTTPS and redirect HTTP to it. Or that you'll always gzip all plaintext. I agree this should be the default, but it may also break lots of stuff. For example some applications (even Hydra has a bug report) don't handle reverse proxy url rewriting with HTTPS.

I think nginx composes nicely at the moment, so including this somehow to be an external module would be optimal.

I'm +1 adding nginx modules under optional switch that follow some upstream very well documented convention (for example hardened TLS based on mozilla recommendations), but I think if we all start pulling in our defaults, we'll be all very angry in a year.

Note: this is my very opinionated view, I'm open for a discussion :)

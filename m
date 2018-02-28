From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle optional dependencies not available on the given (host) platform?
Date: Wed, 28 Feb 2018 18:14:02 +0000
Message-ID: <35906.c369331059@nixpkgs.nixlore.dev>
In-Reply-To: <35906@nixpkgs.nixlore.dev>
References: <35906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369331059
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 so I'd have `foo` attribute and an `optionalFoo` attribute that is `null` on unsupported systems and thus can be safely added to inputs.

Speaking of limitations of bash... We may want to take advantage of `__structuredAttrs = true` here.

I'm definitely in favor of `inputs` being a list (set?) of packages with optional tags like `buildTime = true` and `propagated = false` if we can make that work nicely.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to resolve recursive library/test dependencies in Haskell?
Date: Fri, 04 May 2018 08:20:22 +0000
Message-ID: <34110.c386534633@nixpkgs.nixlore.dev>
In-Reply-To: <34110@nixpkgs.nixlore.dev>
References: <34110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34110#issuecomment-386534633
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. Apparently I misunderstood your example. In that case, just do the overrides the other way round. Pass a `dontCheck lib` version to `test-util` for the build, then use that to build a tested version of `lib`.

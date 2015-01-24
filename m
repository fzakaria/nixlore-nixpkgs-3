From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update pew to 0.1.14
Date: Sat, 24 Jan 2015 10:45:21 +0000
Message-ID: <5876.c71310394@nixpkgs.nixlore.dev>
In-Reply-To: <5876@nixpkgs.nixlore.dev>
References: <5876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5876#issuecomment-71310394
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that the issue is that pypy doesn't have its python.majorVersion correctly set

This was incorrect: pypy had a `pythonVersion` attribute, and the correct approach for interpreter-agnostic code is to rely on that. That attribute though was missing from the other interpreters.

Now it should be fixed

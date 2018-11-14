From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: shrink output size / closure
Date: Wed, 14 Nov 2018 05:02:47 +0000
Message-ID: <43813.c438538464@nixpkgs.nixlore.dev>
In-Reply-To: <43813@nixpkgs.nixlore.dev>
References: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813#issuecomment-438538464
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think even with 0.18 Bazel uses the embedded JDK for running, so the closure doesn't need the jdk, we only need the jdk to build Bazel, not to run it.

Is it possible to declare a build time dependency in a derivation and exclude it from being a runtime dependency in the closure?

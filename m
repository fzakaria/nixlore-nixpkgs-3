From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with nix-build
Date: Fri, 31 Jul 2015 15:34:51 +0000
Message-ID: <7712.c126726351@nixpkgs.nixlore.dev>
In-Reply-To: <7712@nixpkgs.nixlore.dev>
References: <7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7712#issuecomment-126726351
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you try `preConfigurePhase` instead of `configurePhase`?
I've recently got into same problem, that `configurePhase` override stopped working.

Another solution is to move all build steps to `installPhase` and specify

```
phases = "installPhase";
```

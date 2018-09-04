From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 04 Sep 2018 15:51:19 +0000
Message-ID: <45717.c418420011@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418420011
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But you do need to check for the specific architecture from time to time.

That is not OS-specific, so it should be done not with `system` but with:
```nix
stdenv.hostPlatform.isArm && stdenv.hostPlatform.parsed.cpu.version <= 6
```
That's a totally legit use-case, but not one which I think is common enough to deserve a shorthand.

> I don't see how that's related at all...

That was just an off-topic aside, but I meant that not caring about the build platform is a good sign that cross builds ought to work. If a package does care about the build platform, then they need also *explicitly* allow varying the host and build platforms independently for cross to work. But if it truly doesn't care, then they are allowed to vary independently by parametricity.

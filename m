From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Wed, 13 Jun 2018 11:10:41 +0000
Message-ID: <29335.c396900885@nixpkgs.nixlore.dev>
In-Reply-To: <29335@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#issuecomment-396900885
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a build running to confirm whether it is as I say.

@bendlas Can confirm, the build succeeds with `enable_swiftshader = true;` and `cp -v "$buildPath/swiftshader/"*.so "$libExecPath/swiftshader/"` reintroduced, and this makes SwiftShader based WebGL work again.

The graphics look a little off/corrupted when swiftshader is used vs my normal GPU, but that's an upstream problem, not a nixpkgs problem.

So I think we should thange the derivation to copy exactly when `enable_swiftshader` is given.

I'll file a new issue to track this (**edit:** #41918).

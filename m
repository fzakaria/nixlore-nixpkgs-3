From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rng-tools: 6.6 -> 6.7 and libp11: 0.4.9 -> 0.4.10
Date: Thu, 25 Apr 2019 02:14:52 +0000
Message-ID: <60142.rc278376887@nixpkgs.nixlore.dev>
In-Reply-To: <60142.rc278363382@nixpkgs.nixlore.dev>
References: <60142@nixpkgs.nixlore.dev> <60142.rc278363382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60142#discussion_r278376887
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -8,32 +8,43 @@
>    # Not sure if jitterentropy is safe to use for cryptography
>    # and thus a default entropy source
>  , jitterentropy ? null, withJitterEntropy ? false

I have seen that pattern in quite a few places but must admit I'm not really convinced about it. If you try building with a feature enabled but the relevant library is missing, the build will simply error out, so except for large packages where it could blow up 20 minutes into the build and we therefore want it to stop immediately, I don't really think we gain anything. That's just my opinion of course.

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: invariant violation: no "data" output for enableSeparateDataOuput with custom outputs
Date: Fri, 16 Feb 2018 16:02:58 +0000
Message-ID: <35032.c366277278@nixpkgs.nixlore.dev>
In-Reply-To: <35032@nixpkgs.nixlore.dev>
References: <35032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35032#issuecomment-366277278
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleaned that code up a bit in 25ee2516c2f8368eb348630ab3004bb72e2c73f0. Apparantly, that if-then-else conditional slipped in by accident when the multi-outputs PR was merged. It would be nice to guard against an inconsistent state, i.e. by means of an `assert`ion. Not sure how to accomplish that in a way that's resistant against `overrideAttrs`, though.

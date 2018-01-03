From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Wed, 03 Jan 2018 10:28:30 +0000
Message-ID: <33312.c354979843@nixpkgs.nixlore.dev>
In-Reply-To: <33312@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#issuecomment-354979843
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it's ok to break existing uses of `haskellPackages.callCabal2nix "foo" (builtins.filterSource ...) {}` and instruct users to switch to `cleanSourceWith`?

I don't know ... I have no idea how many people are actually using this idiom and would therefore be affected by this change. Personally, I think that it's okay'ish to break backwards-compatibility if there is a sufficiently self-explanatory error message.

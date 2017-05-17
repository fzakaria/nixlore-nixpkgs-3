From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: fixes darwin build
Date: Wed, 17 May 2017 07:07:26 +0000
Message-ID: <25837.r38584779@nixpkgs.nixlore.dev>
In-Reply-To: <25837@nixpkgs.nixlore.dev>
References: <25837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25837#pullrequestreview-38584779
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs some changes to work properly without xcode (or with sandboxing) gyp needs an [xcode patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/nodejs.nix#L46) similar to nodejs. Currently this will fail with `gyp: No Xcode or CLT version detected!` on hydra.

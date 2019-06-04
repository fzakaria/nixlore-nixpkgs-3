From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Tue, 04 Jun 2019 13:32:44 +0000
Message-ID: <61067.c498673260@nixpkgs.nixlore.dev>
In-Reply-To: <61067@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#issuecomment-498673260
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chreekat I definitely agree with you.  The `callFoo2nix` functions all output different things, and it is tough to know in advance what you can expect from them without reading the documentation.

If you have any suggestions on how better name the two functions I've added here (`callStack2nix` and `callStack2nixPkgSet`), please let me know.

`callCabal2nix` produces a derivation for building the specified package, so maybe we could change `callStack2nixPkgSet` to actually be `callStack2nix`, and then have the current `callStack2nix` function be called something like `generateStack2nix`.

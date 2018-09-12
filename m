From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Wed, 12 Sep 2018 02:38:24 +0000
Message-ID: <45960.c420492496@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-420492496
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wookie` and some other packages are broken by dependence on `cl-libuv`. `cl-libuv` was fixed in https://github.com/orthecreedence/cl-libuv/pull/15 which is a part of 2018-08-31 quicklisp release (and probably the previous one too). I did not manage to regenerate Lisp packages in Nixpkgs with it after making [some](https://github.com/orivej/nixpkgs/commit/lisp-modules) progress: `quicklisp-to-nix-system-info` seems to be unable to process `css-selectors-stp` (infinite loop?).

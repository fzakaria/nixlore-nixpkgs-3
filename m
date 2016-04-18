From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Mon, 18 Apr 2016 22:11:28 +0000
Message-ID: <10874.c211601724@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-211601724
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, to actually get to specifics, here is what I think the first step should be.

Currently `top-level/*`  calls into `stdenv/`, and also vice versa. I think we can and should break the cycle, and the correct and easier, but perhaps counter-intuitive way to do this, is only have `stdenv/*` call `top-level/*`. What do you all think?

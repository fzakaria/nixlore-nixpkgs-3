From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] llvm 3.9: Download and build Polly
Date: Wed, 07 Dec 2016 03:33:18 +0000
Message-ID: <20941.c265346336@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941#issuecomment-265346336
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a problem in [this bit of code](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L419).

It thinks that in cc-wrapper `ccCFlags+=` is a variable being assigned called `ccCFlags+`, as opposed to the variable`ccCFlags` being updated.

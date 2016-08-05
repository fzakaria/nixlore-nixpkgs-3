From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wraith: 1.4.6 -> 1.4.7, fixes build
Date: Fri, 05 Aug 2016 22:09:28 +0000
Message-ID: <17541.c237977740@nixpkgs.nixlore.dev>
In-Reply-To: <17541@nixpkgs.nixlore.dev>
References: <17541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17541#issuecomment-237977740
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One style-related mistake that I made in this package which I never corrected is that I used `${openssl.out}` and `${openssl.dev}` instead of `${getOutput "out" openssl}` and `${getDev openssl}`, respectively. These helper functions are defined in `lib/attrsets.nix` and will fallback to other outputs.

Otherwise everything looks fine.

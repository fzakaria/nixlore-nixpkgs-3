From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cURL 7.62 in nixpkgs 18.09 broke sssd build
Date: Wed, 05 Dec 2018 15:52:02 +0000
Message-ID: <51106.c444534772@nixpkgs.nixlore.dev>
In-Reply-To: <51106@nixpkgs.nixlore.dev>
References: <51106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51106#issuecomment-444534772
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging. Apparently, the derivation for the patch is built, but the resulting `duplicate-case-value.diff` in the store is empty. I see that [`fetchpatch` should error out on empty patch files](https://github.com/NixOS/nixpkgs/blob/e814fba3168703eed6e2b67200299ea40beca418/pkgs/build-support/fetchpatch/default.nix#L13), which makes this even more surprising.

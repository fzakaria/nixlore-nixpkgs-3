From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use llvmPackages_7 explicitly for ccls
Date: Wed, 13 Mar 2019 11:29:59 +0000
Message-ID: <57565.c472385023@nixpkgs.nixlore.dev>
In-Reply-To: <57565@nixpkgs.nixlore.dev>
References: <57565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57565#issuecomment-472385023
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of interest, what does
>
> ```
> $ nix eval '(with import <nixpkgs> {}; llvmPackages_latest.llvm.name)'
> ```
> return on your machine?

"llvm-8.0.0rc2" so it actually finds 8. So I guess you are correct above that the problem is with 8. So forcing to 7 is accidentally the right solution to this I guess.

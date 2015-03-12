From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openssl should not have runtime dependency on perl
Date: Thu, 12 Mar 2015 21:20:02 +0000
Message-ID: <6763.c78622898@nixpkgs.nixlore.dev>
In-Reply-To: <6763@nixpkgs.nixlore.dev>
References: <6763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6763#issuecomment-78622898
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember openssl has a cool openssl executable :)

On Thu, Mar 12, 2015 at 10:03 PM, Vladimír Čunát notifications@github.com
wrote:

> It installs perl scripts:
> 
> $ nix-build -Q -A openssl
> /nix/store/g2x8nb50bj0ysf7k3kxzm9axgx4hyk4j-openssl-1.0.1l
> $ nix-store -q --references ./result
> /nix/store/7yvf54nxwmaslcgyqfghqsqr1dwmr8ld-glibc-2.20
> /nix/store/c8phpzx00hrfpbjwih1czsag0zgxrs51-bash-4.3-p33
> /nix/store/py2az85s8vfbi26pc9mxcp2q2686gkiv-perl-5.20.1
> /nix/store/g2x8nb50bj0ysf7k3kxzm9axgx4hyk4j-openssl-1.0.1l
> $ grep py2az85s8vfbi26pc9mxcp2q2686gkiv -Rl ./result
> ./result/bin/c_rehash
> ./result/etc/ssl/misc/CA.pl
> ./result/etc/ssl/misc/tsget
> 
> After splitting into multiple outputs, probably only libs should be in the
> default one, so that would get rid of the perl runtime dependency.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6763#issuecomment-78616167.

## 

NixOS Linux http://nixos.org

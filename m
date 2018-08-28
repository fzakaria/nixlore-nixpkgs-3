From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Tue, 28 Aug 2018 06:49:14 +0000
Message-ID: <44937.c416470621@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416470621
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what about my proposal about making coreutils use a *static* openssl?
It's only for the hashing algorithms.

On Mon, Aug 27, 2018 at 10:34:49PM -0700, Vladimír Čunát wrote:
> I'm sorry to say this, but I don't think it's strategic to make openssl a stdenv-rebuilding package.  It's relatively common that it contains a security bug that we want to fix very fast across all channels, and having to rebuild completely everything would be a significant hindrance.
> 
> Therefore I'd give a thought to options where the default coreutils in stdenv does not have this support, though there are complications with this as well &ndash; packages will tend to keep reference to that one (unless we put the `coreutils-with-openssl` into its build inputs), so it will be hard to avoid having both versions in system closure.  Impact of that could be worked around by making `coreutils-with-openssl` mostly from symlinks to the version from stdenv (most of size is locale, for example), though that makes the expression a little more complex.
> 
> -- 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416456847

-- 
(Escriu-me xifrat si saps PGP / Write ciphered if you know PGP)
PGP key 7CBD1DA5 - https://emailselfdefense.fsf.org/

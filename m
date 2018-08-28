From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Tue, 28 Aug 2018 05:34:44 +0000
Message-ID: <44937.c416456847@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416456847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry to say this, but I don't think it's strategic to make openssl a stdenv-rebuilding package.  It's relatively common that it contains a security bug that we want to fix very fast across all channels, and having to rebuild completely everything might be a significant hindrance.

Therefore I'd give a thought to options where the default coreutils in stdenv does not have this support, though there are complications with this as well &ndash; packages will tend to keep reference to that one (unless we put the `coreutils-with-openssl` into their build inputs), so it will be hard to avoid having both versions in system closure.

Impact of that slight bloat could be significantly reduced by making `coreutils-with-openssl` mostly from symlinks to the version from stdenv (most of size is locale, for example), though that makes the expression a little more complex.  EDIT: actually, the best approach might be to simply delete locale and man pages from the stdenv's coreutils :-)

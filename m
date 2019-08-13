From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [WIP] Build nixpkgs with gcc 8 by default
Date: Tue, 13 Aug 2019 21:35:21 +0000
Message-ID: <63132.c521018346@nixpkgs.nixlore.dev>
In-Reply-To: <63132@nixpkgs.nixlore.dev>
References: <63132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63132#issuecomment-521018346
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to help with this PR, I hope there is still a chance for 19.09.
Here is a cutout of the most problematic dependencies (generated with [eval-report](https://github.com/samueldr/nix-review-tools)):

name | count
-- | --
aarch64-linux llvm-7.1.0 | 4491
x86_64-linux qtscript-5.12.0 | 444
aarch64-linux perl5.30.0-B-C-1.55 | 330
x86_64-linux qt-4.8.7 | 229
aarch64-linux linux-4.19.51-libre-src | 81
aarch64-linux xapian-1.4.11 | 68
aarch64-linux linux-5.2-rc4 | 64
x86_64-linux qtscript-5.11.3 | 48
aarch64-linux python2.7-httpretty-0.9.6 | 39
aarch64-linux linux-4.9.181 | 28
aarch64-linux linux-4.4.181 | 27
aarch64-linux python3.7-Faker-1.0.7 | 17
aarch64-linux python3.7-notebook-5.7.8 | 15
x86_64-linux python3.7-scikit-learn-0.20.3 | 15
aarch64-linux buildbot_www-2.3.1-py3-none-any.whl | 14
x86_64-linux xen-4.8.3 | 14
x86_64-linux gmime-3.2.3 | 13
aarch64-linux libc++abi-7.1.0 | 12
aarch64-linux llvm-3.8.1 | 12
x86_64-linux python2.7-Faker-1.0.7 | 10
x86_64-linux arrow-cpp-0.13.0 | 10
aarch64-linux epson-inkjet-printer-escpr2-1.0.29-1lsb3.2.src.rpm | 10
aarch64-linux python3.7-pycurl-7.43.0.2 | 10
x86_64-linux cwrap-5.1 | 6
aarch64-linux llvm-4.0.1 | 6
aarch64-linux ucto-v0.9.6 | 5
aarch64-linux buildbot-grid-view-2.3.1.tar.gz | 5
aarch64-linux buildbot-waterfall-view-2.3.1.tar.gz | 5
aarch64-linux nlohmann_json-3.6.1 | 5
aarch64-linux sbcl-1.5.3 | 5

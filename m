From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ucommon (openssl): use newer openssl
Date: Thu, 02 Apr 2020 08:05:20 +0000
Message-ID: <82688.c607688178@nixpkgs.nixlore.dev>
In-Reply-To: <82688@nixpkgs.nixlore.dev>
References: <82688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82688#issuecomment-607688178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 I'm missing version numbers and CVE numbers in the report. Can you elaborate?

~~Maybe related, but without more details, I can only guess:~~

~~https://github.com/NixOS/nixpkgs/pull/84083~~
~~https://github.com/NixOS/nixpkgs/pull/84084~~

Edit: It turns out, `ucommon` is referring to `openssl_1_0_2`, which has been marked as insecure.

Looking at https://www.gnu.org/software/commoncpp/, it seems like there hasn't been a new release since 2017, so probably openssl 1.1 support just isn't there.

Maybe you should ask on their mailing list, or we should just flip `ucommon` to use `gnutls` (and ditch `ucommon_openssl` alltogether)?

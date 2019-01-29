From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc build fails on staging
Date: Tue, 29 Jan 2019 08:23:07 +0000
Message-ID: <54870.c458449037@nixpkgs.nixlore.dev>
In-Reply-To: <54870@nixpkgs.nixlore.dev>
References: <54870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54870#issuecomment-458449037
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant error is
```
bison --yacc --name-prefix=__gettext --output /build/build/intl/plural.c plural.y
echo '' > /build/build/intl/stamp.oST
plural.y:46.1-7: error: POSIX Yacc does not support %define [-Werror=yacc]
 %define api.pure full
 ^~~~~~~
plural.y:47.1-7: error: POSIX Yacc does not support %expect [-Werror=yacc]
 %expect 7
 ^~~~~~~
```

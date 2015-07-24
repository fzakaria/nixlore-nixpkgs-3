From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: including syslimits.h fails if glibc is in build inputs
Date: Fri, 24 Jul 2015 15:45:42 +0000
Message-ID: <8962.c124562812@nixpkgs.nixlore.dev>
In-Reply-To: <8962@nixpkgs.nixlore.dev>
References: <8962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8962#issuecomment-124562812
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so this is what happens, with the help of @vcunat on IRC that let me understand what's going on:

By default, we have `-idirafter glibc -idirafter gcc`, which leads to the following default search path order for `include_next`: gcc, glibc.

Normal case: gcc, glibc. So syslimits.h is found in gcc, include_next limits.h is found in glibc. OK.

With `-isystem glibc`: glibc, gcc. As expected, because -isystem glibc comes before -idirafter gcc. So syslimits.h is found in gcc, but there's no limits.h next. **KO**.

With `-I glibc`: gcc, glibc. Unexpected, that's because -I ignores the option if it's a system directory, hence glibc is not moved! OK.

With `-idirafter glibc`: gcc, glibc. Not much expected, it's probably getting ignored because there's alread -idirafter glibc by default. OK.

What to do? :)

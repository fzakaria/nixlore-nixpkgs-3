From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Fri, 11 May 2018 15:07:30 +0000
Message-ID: <21471.c388392028@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-388392028
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg: AFAIK Exherbo does nothing special there, but I'd need to check. Speaking from experience, `AC_RUN_IFELSE` isn't especially common for packages to use _explicitly_, and can often be patched out (or have fallbacks patched in) easily enough - most upstreams take cross fixes well. We do [add fallbacks where other autoconf macros use it](https://git.exherbo.org/arbor.git/tree/packages/sys-devel/autoconf/files/7fbb553727ed7e0e689a17594b58559ecf3ea6e9.patch) though.

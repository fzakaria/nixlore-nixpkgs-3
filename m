From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: acct: add apple_sdk.libs.utmp dep
Date: Fri, 19 Feb 2016 09:03:15 +0000
Message-ID: <10969.c186122876@nixpkgs.nixlore.dev>
In-Reply-To: <10969@nixpkgs.nixlore.dev>
References: <10969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10969#issuecomment-186122876
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, seem that this PR did not attract much attention.

Could you please rebase your changes on top of master to fix the current merge conflict ?
You could also make a smaller patch by using

``` diff
+#ifndef WTMP_FILE
+#    define WTMP_FILE "/var/log/wtmp"
+#endif
 #ifndef WTMP_FILE
 #  if defined(__FreeBSD__) || defined (__NetBSD__) || defined(__linux__) \
         || defined(__FreeBSD_kernel__) || defined(__GLIBC__)
 #    define WTMP_FILE "/var/log/account/wtmp"
 #  else
 #    if defined(sun) || defined(AMIX)
 #      define WTMP_FILE "/var/adm/wtmp"
 #    else
 #      if defined(sgi) || defined(SVR4)
 #        define WTMP_FILE "/usr/adm/wtmp"
 #      else
 #        define WTMP_FILE "/usr/adm/wtmp"
 #      endif
 #    endif
 #  endif
 #endif
```

When this is done, we will ask @ zimbatm to merge the changes.

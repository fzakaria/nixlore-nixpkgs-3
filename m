From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: Add NSS modules path to dbus system bus service
Date: Sat, 26 Sep 2020 00:45:41 +0000
Message-ID: <41635.c699248289@nixpkgs.nixlore.dev>
In-Reply-To: <41635@nixpkgs.nixlore.dev>
References: <41635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41635#issuecomment-699248289
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your detailed response 

> Maybe, for some kind of optimisation, dbus does/did not go through the nscd call path. 

dbus is  unaware of `nscd`'s existence. All the logic for delegating `getent` syscalls to `nscd` is in `glibc` itself. If the `nscd` socket is present, then `glibc` will redirect `getent` syscalls to `nscd` instead of `dlopen`'ing nss modules by itself.  This is how we make sure that all processes in NixOS have a consistent view of what NSS modules are there without any ABI issues.  

What we did observe in the past is that `glibc` will fall back to non-nscd if `nscd` doesn't answer within 5 seconds. Then in that case `nscd` is bypassed and `getent` would indeed fail. (https://github.com/NixOS/nixpkgs/issues/55276).  If wonder if that's what was going on here.

> . I am, of course, open for suggestions and further testing. I am not open for a revert based on speculation. But then, who am I.

totally agree. And i won't revert it until I have tested my assumptions. Don't worry .  I'll see if I can make a reproducer in the form of a NixOS test.  worst case is that we have a test that will make sure we do not regress on this issue again, and best case is that we find out the issue is not an issue anymore.

Do you maybe still remember what your LDAP setup looked like? Were you using `sssd` by any chance?

Also do you remember what part of dbus was misbehaving? was it a dbus service? Or specifically dbus itself?

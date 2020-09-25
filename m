From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: Add NSS modules path to dbus system bus service
Date: Fri, 25 Sep 2020 23:59:28 +0000
Message-ID: <41635.c699228180@nixpkgs.nixlore.dev>
In-Reply-To: <41635@nixpkgs.nixlore.dev>
References: <41635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41635#issuecomment-699228180
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your reasoning is wrong, then. This is not what dbus is/was actually doing. glibc provides the interface to resolve user names and ids etc. The actual code path depended on the runtime environment of the calling process (dbus). I suspect (no longer certain, as it has been 2 years) that glibc dlopen's the nss libraries when you call certain interface functions. The effect was (2 years ago) that dbus behaved differently than a (root) login shell, reliably and reproducibly. Maybe, for some kind of optimisation, dbus does/did not go through the nscd call path. Nevertheless, it really didn't, I checked. Call it a bug or a feature. I was certain of my findings and my fix. I am, of course, open for suggestions and further testing. I am not open for a revert based on speculation. But then, who am I.

To recapitulate, the test setup was: Set up an environment that serves users locally and via LDAP. Resolve them 1. via getent/login and 2. via dbus (aka systemd user sessions). 2 years ago, 1. worked while 2. did not without the fix.

From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Sun, 30 Dec 2018 12:24:22 +0000
Message-ID: <46792.c450557313@nixpkgs.nixlore.dev>
In-Reply-To: <46792@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#issuecomment-450557313
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the part of being able to change the password through passwd:
> 
> I think changing these settings directly is posisble, but really depends on other pam modules in there too, and we should extend `nixos/tests/ldap.nix`, to make sure it keeps working :-)

With the currently hardcoded `password requisite pam_unix.so` and the `pam_ldap.so` line put _after_ it and not before, I don't know how to make it work.

Concerning the testing, I am too afraid to spend too much time on learning the testing machinery so far :(

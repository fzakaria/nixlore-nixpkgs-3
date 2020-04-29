From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.ldap is broken
Date: Wed, 29 Apr 2020 10:33:41 +0000
Message-ID: <86305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86305
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.ldap` fails to run - the login attempts fail to connect to the ldap server, exponentially backoff, and timeout eventually.

After some investigation, it seems `openldap.service` on the server fails to start (We don't wait for `openldap.service` it in the test, so it's not clearly visible):

```
invalid config directory /var/db/slapd, error 2
slaptest: bad configuration directory!
```

It could have been broken by 382b0aa52dfd843779bdae73a86438807ea1a2dc.

I opened the `openldap` module and test, and saw a lot of scary stuff w.r.t. how the configuration is handled there. On top of that, the whole `preStart` is entirely overwritten by `nixosTests.ldap` - making me ask myself if what's intended to be done there should probably be moved into the module…

I'd also like to do some refactoring there to use `RuntimeDirectory=` and `StateDirectory=` to create these directories - but I need to understand the usecases, and maybe see some real-world setups.

Pinging some possible users: @Mic92, @fpletz @dasJ @tfc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86305

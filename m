From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Sun, 24 May 2020 19:05:42 +0000
Message-ID: <84633.c633278991@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-633278991
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a (big) change to acme handling. Its current state is here in my repository: https://git.immae.eu/?p=perso/Immae/Config/Nix.git;a=blob;f=modules/private/certificates.nix;hb=HEAD#l76

It should solve most issues reported here and there (note that contrary to my previous comment the `--days 0` flag doesn’t work, I didn’t recheck why but either my memory faults me or it’s an unreleased recent change upstream)

advantages:
- Any change in domain / keytype will be handled properly and regenerate the certificate (currently lego silently ignores a handle a change of domain or a change of keytype). there will be one account created per key-type (could be improved even more to "only one account" but it requires more workarounds)
- A single user "acme" does all the work. "root" only comes at the very last step (ExecStartPost) to copy certificates and give proper rights.

issues:
- Possible race condition if several certificates try to create the "first" account simultaneously (since they share the account folder - per keytype - two concurring instances of lego might end up trying to generate a key simultaneously with bad result. This issue is not new, it’s already the case currently)
- A lot of business rule happen in the bash script to decide what action to take. That will improve with time if lego gets better at handling those rules (change of domain, change of key type, ...)
- Definitely incompatible with pre-20.03 or 20.03 or current unstable (that in particular could be fixed though)

I may create PR for some of the issues if you’re happy with that change.

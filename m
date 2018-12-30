From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Sun, 30 Dec 2018 21:44:38 +0000
Message-ID: <46792.c450588712@nixpkgs.nixlore.dev>
In-Reply-To: <46792@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#issuecomment-450588712
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m I wanted to say changing the hardcoded values to the different settings is ok, in case the configuration then resembles more how it's done in other distros - see [my configuration change in `account` management group](https://github.com/NixOS/nixpkgs/pull/52488).

About the ldap case,
```
password    sufficient    pam_unix.so […]
[…]
password sufficient pam_ldap.so  use_first_pass 
[…]
password    required      pam_deny.so
```

seems to be what distros normally configure, that's pretty much what we have in NixOS (except flipping `password requisite` to `password sufficient` as suggested)

Personally, I fear adding hooks to configure the pam configuration line outside of the pam module itself as suggested in [pam.nix](https://github.com/flokli/nixpkgs/blob/d180bf3862e7c0c6ca7e5963f575483b69e7f04b/nixos/modules/security/pam.nix#L266) since 2013 might become a huge mess of configuration lines with priorities outside the pam module itself and complicate things a lot, so I kinda prefer to just change this in-place, documenting in the release notes as done in #52488.

Still, having some tests ensuring things work as expected (and making sure they don't break in the future) should be the goal, too.

For this PR, you probably only need to do the changes in the pam configuration, extend the ldap server permission configuration, and extend the [`testScript`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/ldap.nix#L93) by running passwd on both clients, verifying the password was changed on the other one, or something similar.

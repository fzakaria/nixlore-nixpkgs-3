From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Tue, 08 Jan 2019 16:41:07 +0000
Message-ID: <46792.c452366484@nixpkgs.nixlore.dev>
In-Reply-To: <46792@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#issuecomment-452366484
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still, having some tests ensuring things work as expected (and making sure they don't break in the future) should be the goal, too.
> 
> For this PR, you probably only need to do the changes in the pam configuration, extend the ldap server permission configuration, and extend the [`testScript`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/ldap.nix#L93) by running passwd on both clients, verifying the password was changed on the other one, or something similar.

So.. using the `nixos/tests/` machinery was not that hard :)
```
nix build -f nixos/tests/ldap.nix
```
Except I've hit a Firefox 63 bug which is unable to load `result/jquery.min.js` because it fails to follow multiple symbolic links correctly, hence I couldn't expand the test results. As a quick and dirty workaround I did:
```
sudo ln -sf $(readlink -e result/jquery.min.js) result/jquery.js
```

I've pushed the tests I was able to write.
I had to rework a bit `openldap`'s `preStart` to use `cn=config` instead of the deprecated `slapd.conf`. Maybe this code could be moved into `nixos/services/` at some point.
Also, since `chpasswd` is only usable by `root` and NixOS's `passwd` does not have `--stdin`, I'm using `expect` to test password changing as a user. I've tried to make those tests robust, but I am no `expect` expert.

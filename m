From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add AppArmor PAM support
Date: Tue, 14 Apr 2015 22:54:32 +0000
Message-ID: <7344.c93103249@nixpkgs.nixlore.dev>
In-Reply-To: <7344@nixpkgs.nixlore.dev>
References: <7344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7344#issuecomment-93103249
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on defining a set of sane defaults that people can build their own RBAC systems on.
It's all just regular AppArmor profiles after all, so you don't need much to get going, but it has to be safe to enable with 'session required' and that requires a bit of scaffolding. The general idea is that admin should be able to enable RBAC without causing disruption and then incrementally define additional roles per site requirements.

I'm thinking that if "^root" transitions into an unconfined shell you're pretty much safe to experiment with adding profiles for other roles without doing too much damage (you'll always be able to get in as root). This in itself would do much to minimize potential disruption (of course, with NixOS you can always boot into an older config, but that's a hassle).

I'm also thinking that it makes sense to have "^users" transition to a "login_user" profile which would basically allow anything a normal user would need to be productive (again to avoid disruption). Admin could constrain individual users by adding hats matching their login name (AppArmor is currently configured to match first login user name or else user's primary group, before falling back to "^DEFAULT").

The "default" profile (whatever "^DEFAULT" transitions into, if anything) could be a restricted version of login_user or could be left blank to block non-user logins. The most compatible option would perhaps be to allow "default" to read/write their own files and execute anything from the store subject to profile inheritance (`/nix/store/*/bin/* Px`, or whatever) but not do too much else.

Finally, we'd need to define profiles for the PAM-enabled executables that should trigger attachment at the user level (su, login, whatever). Without this, attachment won't occur at all, as far as I can tell (from experimenting on my own system) (EDIT: this is incorrect).

Anyway, that's what I got thus far, there are probably lots of details to be hashed out. I'm not sure to what extent there is interest in having something like this in NixOS, but I think it'd be nice to at least have a somewhat sane path to a working RBAC system.

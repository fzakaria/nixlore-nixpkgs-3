From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Fri, 17 Apr 2020 20:30:35 +0000
Message-ID: <83769.c615450227@nixpkgs.nixlore.dev>
In-Reply-To: <83769@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#issuecomment-615450227
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I think the best would be to not create them, if `usersFile` or `aclFile` was not specified, but make them both types.str, so building the configuration does not fail, but the files are created if they don't exist at service startup.
> > > 
> > > 
> > > On the other hand: If the file can't be created or has the wrong permissions, the service will fail at startup, which makes this kind-of dependent on the system and not 100% reproducible. I think the [wireguard module](https://github.com/NixOS/nixpkgs/blob/74c0ce53763218b591fa4aac5899b9dfdb95f90f/nixos/modules/services/networking/wireguard.nix) does a similar thing with `types.str` and the private key.
> > 
> > 
> > Sure, but what about leaving default value of `usersFile` and `aclFile` set to `datadir`, i.e. `/var/lib/dokuwiki/${name}` ant not null (as you had in previous commits)? Would that hurt anything? I think it's quite neat that it kind of works right out of the box, but the user can still change it if needed.
> 
> I thought about it, but that would mean creating `aclFile` even if `acl` is used. So changes to `aclFile` would not affect anything. Same if `aclUse` is false, there would still be a `usersFile`.

Ok, let's leave it be, it's just a minor nitpicking anyway.

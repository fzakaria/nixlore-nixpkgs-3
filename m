From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-managed mutable state?
Date: Wed, 25 Nov 2015 21:43:18 +0000
Message-ID: <7420.c159737742@nixpkgs.nixlore.dev>
In-Reply-To: <7420@nixpkgs.nixlore.dev>
References: <7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7420#issuecomment-159737742
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, here are some preliminary thoughts based on what we discussed and other things that have crossed my mind since then:

The ultimate goal is to give the computer some degree of knowledge about the mutable state handled by a service. This would allow us to better isolate services (containers/namespaces to prevent them from touching things at runtime), capture their current state, back it up, restore it, upgrade it, and generally abstract over other annoyances in that space.

At the highest level, we break state into providers and consumers. Consumers request a place (or many) of tagged/named state to store things from the provider, which is managed by NixOS (or something related).

Examples of potential state providers:
- Filesystems (lots of different flavors)
- Temporary storage (different flavors with different properties)
- Postgresql (provides SQL databases/schemas, consumes filesystem state)
- Mysql
- Cassandra
- Proxies for remote versions of the above (e.g., I should be able to say that my postgresql lives elsewhere and have things work sensibly)

Consumers should be obvious.

At a minimum, a state provider should be able map a "tag" to a meaningful and stable domain-specific identifier structure. For example, the filesystem provider might take the tag "foo" and map it to `"/nix/state/fs/foo"` (TODO: think harder about mount points and multiple filesystems). A postgres provider would take a tag "foo" and give me some sort of attrset containing a domain+port and a DB name within it, or possibly a local unix socket also with a DB name. These state "pseudo-derivations" should also be enumerable from an evaluation, so that I can ask what state my `nixos-rebuild switch` is using.

Once we have a couple of basic providers in place, we can start taking a NixOS module attribute like `services.postgresql.dataDir` and have it default to an expression that looks something like `state.fs "postgresql.default"`, instead of `/var/db/postgresql` (TODO: think about migration path for people who never overrode the default value and don't want their DB to disappear when they upgrade NixOS).

Once we have that basic mechanism in place and a few things using it, we can start adding functionality to it. Key aspects I can think of:
- "Version"/upgrades/downgrades: consumers might be able to compute some sort of version of the state they store in a given producer. This version indicator could be valuable input for a `nixos-rebuild switch`, since perhaps it's non-trivial/impossible to switch back after upgrading to a new state version. We'd likely want `nixos-rebuild` to warn us that a downgrade is not possible or will break in such scenarios. Or perhaps run an upgrade/downgrade process if one is defined! This would be defined on the consumer level because different services use different processes to determine what version they're at and how to upgrade/downgrade their data.
- Backup/restore: a producer can capture a bundle of the data used by a process for backup and restore purposes
- Is the consumer's data inherently consistent? If not, perhaps let consumers provide a way to specify how to lock/unlock/sync their data so that a backup can be performed.
- Is the consumer's data shared? or is it wholly owned by the service? That might be the case for a remote database server, in which case we know that we shouldn't allow people to blindly restore database backups, for example, and restore procedures might be more complicated.
- Is the consumer's data a cache that can be regenerated? Might be good to know that when backing things up, and would also help people get a good overview of how state works on their system.
- Does the data provider support cheap snapshots? That might change our backup strategy. This is the case for e.g., cassandra or ZFS/btrfs-based filesystem providers.
- How do you initialize the state when you first set up the service?
- Whether the state can be shared in multiple places in the same config (i.e., should I barf if there are two references to the same state token?)

Not every state provider would need to provide all (or any) of these features, but they could get layered on as we get better understanding of how the state flows across these things.

These tagged state "receptacles" (trying to avoid calling them containers) would not go away if unreferenced in a given configuration. You should be able to ask for all of the state the Nix state manager knows about and optionally collect it if you don't use a service anymore.

That's all for now, but please comment/add feedback! I'll write more when I've thought more about what it should look like implementation-wise.

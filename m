From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-managed mutable state?
Date: Tue, 22 Dec 2015 12:53:28 +0000
Message-ID: <7420.c166610151@nixpkgs.nixlore.dev>
In-Reply-To: <7420@nixpkgs.nixlore.dev>
References: <7420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7420#issuecomment-166610151
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I haven't noticed this issue so far, but I have created something called Dysnomia (https://github.com/svanderburg/dysnomia) that is primarily used by Disnix to take care of deployment of mutable components, such as databases. 

Although Dysnomia (previously called: Disnix activation scripts) was originally designed as a plugin system for Disnix, it can also be used as a stand-alone tool. (In theory) it can also be integrated into the appropriate NixOS modules to take care of deploying units of mutable state.

In Dysnomia, I have tried to map many Nix concepts to units of mutable state. For example, there is a system that marks state as obsolete and a garbage collector that removes units of obsolete state.

Moreover, there is a snapshot store (that shares concepts with the Nix store) in which snapshots can be stored and uniquely addressed.

I have given the NixOS integration some thought (already in my PhD thesis) but never made any serious efforts in doing so, although I don't think it would be that difficult to do. It's just simply that I never reserved any time for it.

Although Dysnomia is conceptually nice in some ways, it may not always be the best fit. For example, serializing the snapshot of the full state of a database and writing it to the file system can be quite costly. In such cases, database replication engines or filesystem-level snapshot solutions would be a better fit, although these solutions have drawbacks as well.

Because of the costs of serializing snapshots to the filesystem, Disnix does not use snapshotting by default -- it must be explicitly enabled by annotating a subset of services.

Maybe it would be a nice thing to provide Dysnomia integration into NixOS, but for similar reasons as Disnix, I would not recommend to enable this functionality by default.

Moreover, the ideal way to manage state generically (with similar quality attributes as Nix) is an open question that remains difficult to answer IMO. I haven't found an optimal solution -- Dysnomia is a solution that works in some cases, but it's definitely not the best.

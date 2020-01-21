From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add authentication option
Date: Tue, 21 Jan 2020 01:46:03 +0000
Message-ID: <68353.c576483805@nixpkgs.nixlore.dev>
In-Reply-To: <68353@nixpkgs.nixlore.dev>
References: <68353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68353#issuecomment-576483805
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scriptkiddi yes! @grahamc, @flokli, and myself had a chat about this last week. We all agreed that declarative, reproducible database provisioning in the NixOS module system is a good thing.

Currently we have declarative provisioning but we decided we want to take this a step further and make it reproducible, so that the `mysql` and `postgresql` modules can become true to the spirit of NixOS.

To that end we have decided a program/script needs to be written to handle user and database provisioning, in the same way that a program/script exists to manage system user accounts in NixOS. The program/script would take a `json` file (describing what database users and databases are desired) as input and then compare that against the existing database users and databases that `mysql` (or `postgresql`) already have and create the users required to achieve this result.

A couple notes...
- we want to add `services.mysql.mutableUsers` and `services.postgresql.mutableUsers` options which provides similar to functionality as `users.mutableUsers`
- while we want to delete database users which aren't declared in `configuration.nix` when `mutableUsers` is set to `false`, we never want to delete databases when they are not in `configuration.nix`, similar to how we never delete users home directories in the same scenario
- the program to handle user and database provisioning would ideally be written in `rust`
- we are looking for people to hack on this with us, especially the (ideally `rust`) program/script to create and delete database users, and create databases as described by `configuration.nix`
- it would be fantastic if we could have this ready for the `20.03` release... which is a tight timeline, but hey let's try our best right?

I'm really hoping a few people from this thread will be interested in hacking on this. @Scriptkiddi, @talyz, @florianjacob ... maybe @petabyteboy - any interest? `rust` skills in demand :smile: 

PS. @talyz since this is a fairly breaking change it is a great time to design module options from ground up! So all the goodness (`postgresql` extensions) that you were hoping for **will** happen with this change. I look forward to your contribution on this. Thanks for https://github.com/NixOS/nixpkgs/pull/75688 as a `bash` implementation.

From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Wed, 04 Jun 2014 04:54:00 +0000
Message-ID: <2821.c45051506@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45051506
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But how will you guarantee identical ordering on two systems running the
same configuration but different uptimes?

Wout.
On Jun 4, 2014 3:42 AM, "Roger Qiu" notifications@github.com wrote:

> When making:
> 
> users.mutableUsers = false;
> 
> This means any new users and new groups created from configuration.nix
> needs to have a specified UID or GID.
> 
> I was thinking that is this is unnecessary. When you first create a new
> machine, you don't know UIDs or GIDs are available to be used. Can Nixos
> just create those users/groups and leave the system to specify the UID/GID
> and then enforce immutable users afterwards. The system shouldn't need to
> prevent the dynamic creation of users/groups inside the configuration
> phase, only afterwards?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2821.

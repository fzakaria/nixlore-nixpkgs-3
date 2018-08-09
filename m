From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Thu, 09 Aug 2018 16:27:59 +0000
Message-ID: <44556.c411817534@nixpkgs.nixlore.dev>
In-Reply-To: <44556@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#issuecomment-411817534
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the thing mentioned by @srhb in https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208901272 we had a small discussion about it: https://logs.nix.samueldr.com/nixos-dev/2018-08-09#1533829782-1533831340;

I personally like to have this additional complexity of having path and option specs combined. I feel it makes more sense, since a spec of a specific name can be one of either, which corresponds to this `name -> path/attrset` mapping.

But it also has the potential for messing up the implementation (the `isAttrs` distinguishing), which I think is also important to get right, especially with security related things, nothing sensitive should land in the store and such.

An actual *good* solution would be to have ADT's in the module system (see @shlevy's https://github.com/shlevy/nix-adt, which I think doesn't fully fit into the module system however), but that's probably a bit off as of now.

@johanot What do you think of this? I'm good with either, keeping the options for path/attrsets together or splitting them.

When that's cleared up, this PR looks about ready for merging to me :)

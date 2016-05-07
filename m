From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Sat, 07 May 2016 08:00:24 +0000
Message-ID: <9250.c217617368@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-217617368
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the process of Nixifying my home network right now and one of the things I want to do is start using nixup (based on the revisions by @zimbatm to the work @ts468 has done) to manage some local configuration stuff.

Currently, I use a tool called [super-user-spark](https://github.com/NorfairKing/super-user-spark) (also [in nixpkgs](https://github.com/NixOS/nixpkgs/blob/7475728593a49f09c4b7b959b15513aee38ab4b4/pkgs/applications/misc/super_user_spark/default.nix)) to manage my dotfiles. It has a lot in common with other simple link-based tools for dotfile management, but what I love about it is its [very simple syntax](https://github.com/NorfairKing/super-user-spark/blob/master/doc/language.md). By default, it won't overwrite files that already exist, and it can use hardlinks as well as symlinks.

Anyway, I'm going to try switching some of my dotfile management over to nixup. I'll let y'all know how it goes, and of any changes I end up making along the way. One thing I'm thinking about is maybe having nixup use SUS, which does seem a little less scary to me than having it directly modify text files in $HOME.

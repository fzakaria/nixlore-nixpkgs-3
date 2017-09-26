From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 06:27:33 +0000
Message-ID: <9682.c332099143@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332099143
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main thing I want to accomplish is to distinguish between the versions *of packages*, and the versions *of derivations*.

A nix-channel is a tree of `.nix` files that define *how to get* packages. The `.nix` derivations themselves can be, and are updated independent of package versions. You can generally consider a nix-channel to correspond with a version of those *derivations*.

...but a nix-channel should *not* explicitly mean *package version*. You should be able to have multiple package versions defined by a channel.

One of the great strengths of Nix is the ability to *use* multiple versions of packages in the same system without renaming that package's files! So why are we renaming the packages themselves?

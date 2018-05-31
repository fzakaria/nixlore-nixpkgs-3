From: "adamnovak" <adamnovak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of bootstrap-stage0-binutils-wrapper, required for more or less every other package, fails due to failure to chmod things
Date: Thu, 31 May 2018 23:28:45 +0000
Message-ID: <41341.c393713911@nixpkgs.nixlore.dev>
In-Reply-To: <41341@nixpkgs.nixlore.dev>
References: <41341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41341#issuecomment-393713911
X-GitHub-Login: adamnovak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually clearing the group sticky bit recursively on the store seems to fix the problem.

I would like to keep the sticky bit on, though; I would like to be able to let multiple people work on the same store with user and group write permissions (and the sticky bit set to make sure the right group is used).

Moreover, Nix ought to be able to unset the sticky bit itself on particular files or directories, if it really needs it unset, instead of failing to build anything.

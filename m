From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add crypto options
Date: Sun, 10 Jun 2018 15:58:28 +0000
Message-ID: <41798.c396060095@nixpkgs.nixlore.dev>
In-Reply-To: <41798@nixpkgs.nixlore.dev>
References: <41798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41798#issuecomment-396060095
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> type error

The type needs to be `types.nullOr (types.listOf types.str)` for that.

> I don't plan ...

But what is your criteria for adding something from `man ssh` to the nixos module? Usefulness at this moment?

NixOS is a fairly paranoid distro so we have a lot of crypto options already and adding some more wouldn't be out of style (and unhardcoding hardcoded ones would even be useful).

On the other hand, adding service bloat for some arbitrary set of options feels counterproductive to me.

I feel like what you really want here is pieces of `man ssh` documentation in `man configuration.nix` (aka Ted Nelson's Xanadu-style hypertext) which, indeed, is very useful. What is needed here is another generic hypertext mechanism like `relatedPackages`, not copy-paste bloat.

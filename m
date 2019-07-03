From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 16:58:57 +0000
Message-ID: <64209.c508175156@nixpkgs.nixlore.dev>
In-Reply-To: <64209@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#issuecomment-508175156
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is exactly the `setuid` scenario indeed. OTOH, `sudo` is actually designed to work around the security shortcomings of `setuid`.

BTW, this “cleaning $PATH” behavior is very similar to the “cleaning $HOME” behavior we already have, and has similar inconvenience level: user-level config (vs. user-level packages) don't get in, because they would be dangerous as they'd allow unexpected software to run as root (eg. `.vimrc` or similar).

Arguably managing all one's packages through `home-manager` is thus a broken workflow (it installs packages for root as a user), and it makes sense to make it no longer work. OTOH, it is convenient.

I'm personally in favor of this change, mostly because people expect `sudo` to clean $PATH, while they don't expect `setuid` to, as it's the way all other distros do it.

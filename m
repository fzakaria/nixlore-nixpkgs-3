From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.fetchGit cannot find git binary
Date: Sun, 15 Sep 2019 08:12:12 +0000
Message-ID: <68828.c531544783@nixpkgs.nixlore.dev>
In-Reply-To: <68828@nixpkgs.nixlore.dev>
References: <68828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68828#issuecomment-531544783
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git is an impure dependency of Nix and needs to be installed additionally, as you've found out.

> I would expect builtins.fetchGit to have the git package available.

It was decided not to because minimal systems may not need git.

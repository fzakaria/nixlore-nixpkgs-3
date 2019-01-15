From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Tue, 15 Jan 2019 12:07:00 +0000
Message-ID: <51025.c454370399@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-454370399
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr You should not have to change anything.

This seems to be a Nix problem.
 - Nix will copy dangling symlinks into the store instead of following them, issue: https://github.com/NixOS/nix/issues/1232
 - Surprising canonicalization behavior in evaluation masked this problem before 5f894a6

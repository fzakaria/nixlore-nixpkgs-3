From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Sat, 13 Apr 2019 02:11:08 +0000
Message-ID: <59372.c482767851@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-482767851
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to get it to pretty much the state I wanted: It will create a new git worktree for each thread in the pool and run the update script there. Then it will commit the change in the worktree and cherry pick it in the main repo, releasing the worktree for a next change.

I have two gripes with this:
1. It feels slow. Though, I am not sure if it is not just in my head.
2. The worktree tempdir is created in `/run/user/1000/`, quickly running out of space – had to run it under `env TMPDIR=/tmp`.

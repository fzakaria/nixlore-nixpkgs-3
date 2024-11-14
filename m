From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub is not reproducible when export-subst is used
Date: Thu, 14 Nov 2024 10:16:06 +0000
Message-ID: <84312.c2475948960@nixpkgs.nixlore.dev>
In-Reply-To: <84312@nixpkgs.nixlore.dev>
References: <84312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84312#issuecomment-2475948960
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, Nix built-in fetching is partially affected by this
- `fetchTree`/`git`, `fetchGit`, fixed for at least non-local repos in https://github.com/NixOS/nix/issues/7596 (local ones might not unsmudge; technically a different issue)
- `fetchTree`/`github`: still affected afaik

`fetchTree` backs flake inputs.
Nixpkgs should keep using FODs, as they're lazier and optimized away when the build product is cached; just adding context here.

From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.commitIdFromGitRepo: support git-worktree
Date: Tue, 14 Jan 2020 09:16:34 +0000
Message-ID: <77473.c574078389@nixpkgs.nixlore.dev>
In-Reply-To: <77473@nixpkgs.nixlore.dev>
References: <77473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77473#issuecomment-574078389
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elseym Hi, this commit seems to break nixpkgs as a submodule.
```
while evaluating 'pathIsRegularFile' at /path/to/project/nixpkgs/lib/sources.nix:13:23, called from /path/to/project/nixpkgs/lib/sources.nix:124:39:
string '../.git/modules/nixpkgs/commondir' doesn't represent an absolute path, at /path/to/project/nixpkgs/lib/sources.nix:13:29
```

From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix cargo sha
Date: Tue, 21 Jul 2015 19:02:44 +0000
Message-ID: <8862.c123444567@nixpkgs.nixlore.dev>
In-Reply-To: <8862@nixpkgs.nixlore.dev>
References: <8862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8862#issuecomment-123444567
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I just tried to build without `leaveDotGit` and it seems to build and work fine, apart from some error messages during the build due to the lack of a `.git` directory, and the lack of the git commit in the output of `cargo --version`.

Since the `leaveDotGit` is causing more problems than it solves, I think I will remove it instead of merging this PR to update the hash once again. I will close this PR later when I push the fix.

BTW, the `leaveDotGit` was introduced by @madjar, so maybe he can clarify if anything else could be broken.

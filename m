From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: remove only .git folder
Date: Thu, 19 May 2016 13:05:35 +0000
Message-ID: <15469.c220318017@nixpkgs.nixlore.dev>
In-Reply-To: <15469@nixpkgs.nixlore.dev>
References: <15469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15469#issuecomment-220318017
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building upon @dezgeg s expression I produced a list of the hashes
https://gist.github.com/groxxda/0f5ff6e5f905534acd9690c42a0d9b17

I added to `pkgs/build-support/fetchgit/default.nix`: 
`meta.passthru._debugGitHashes = { inherit url rev md5 sha256 leaveDotGit fetchSubmodules deepClone branchName name; };`

and altered find-fetchgits.nix to check for this variable and output a nix-prefetch-git command based upon them: https://gist.github.com/groxxda/c205a41f5e70edac3c1bd731ab943d36

then some shell hacking to fetch everything and generate the output.

If it's of use, I'll post the shell snippets so someone else can run everything and we can compare the hashes. A simple sed s/old/new/ on the nixpkgs repo should then be enough to update the hashes.

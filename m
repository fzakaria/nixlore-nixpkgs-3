From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Tue, 30 Jun 2015 18:31:00 +0000
Message-ID: <8567.c117293392@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-117293392
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most obvious differences are inside the fetched submodule in `src/rust-installer`, specifically:
1. In the old clone, there is a `.git/shallow` file (which contains a hash). This file doesn't exist in the new clone.
2. In the new clone, there is a new `.git/refs/remotes` directory, which itself contains an empty `origin` subdirectory. The old clone doesn't have these directories.

It seems that there are also differences in the pack files, but I haven't examined these.

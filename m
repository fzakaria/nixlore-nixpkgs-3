From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Tue, 08 Oct 2024 02:25:11 +0000
Message-ID: <8567.c2398540893@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2398540893
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are valid use-cases for `leaveDotGit`: Extracting information from .git deterministically (i.e. current commit hash) and then manually removing .git before FOD hashing is still deterministic.

These use-cases could be retained more safely by introducing an argument for commands to be run before .git removal though.

Deprecating `leaveDotGit` in favor of that new argument could perhaps happen as a `fetchgit2` as there are other issues with the current incantation too:

https://github.com/NixOS/nixpkgs/issues/347212

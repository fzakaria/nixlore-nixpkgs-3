From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitLocal uses an incorrect way to get the git directory
Date: Sat, 07 Nov 2015 21:25:36 +0000
Message-ID: <10873.c154753028@nixpkgs.nixlore.dev>
In-Reply-To: <10873@nixpkgs.nixlore.dev>
References: <10873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10873#issuecomment-154753028
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! So I forgot that the git repo I tested it with is on an NTFS partition, and the FUSE NTFS driver doesn't support/enforce permissions. That means we either need to copy the whole git repo (or at least `.git`) to somewhere we have write access, or just go with what's currently in the index. Yuck. Which option is more palatable to you?

Good catch and good solution re submodules. I wish that command returned an absolute path, but that is not necessary by any means. Perhaps we should also take an optional arguments for specifying the git directory and working directory, as git allows those to be independently located.

[Finally I'd like to get some code reuse going between the second derivation and fetchgit, as once the `.git` directory is ready, I'd imagine they both want to basically do the same thing with it. But that is a longer term project.]

Sorry again for this inconvenience.

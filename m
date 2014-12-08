From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: set deepClone if leaveDotGit is set
Date: Mon, 08 Dec 2014 07:35:57 +0000
Message-ID: <5252.c66033417@nixpkgs.nixlore.dev>
In-Reply-To: <5252@nixpkgs.nixlore.dev>
References: <5252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5252#issuecomment-66033417
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICS, this has nothing to do with submodules; there is a separate `fetchSubmodules` option to fetch submodules. But the help text of nix-prefetch-git seems wrong, it says that both deepClone and fetchSubmodules fetches submodules:

```
      --deepClone     Clone submodules recursively.
      --no-deepClone  Do not clone submodules.
      --leave-dotGit  Keep the .git directories.
      --fetch-submodules Fetch submodules.
```

What happens without deepClone is that you get a shallow clone, one where "git describe" doesn't work.

An alternative to this PR is to leave defaults alone, but expose a deepClone parameter in fetchgit. I'm not sure what is better.

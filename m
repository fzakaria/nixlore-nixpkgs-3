From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit is non-deterministic when given leaveDotGit = true and fetchSubmodules = false
Date: Thu, 15 Jan 2015 02:17:34 +0000
Message-ID: <5777.c70029926@nixpkgs.nixlore.dev>
In-Reply-To: <5777@nixpkgs.nixlore.dev>
References: <5777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5777#issuecomment-70029926
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried diffing two of the outputs:

```
~/src/bundix ((detached from fa9302f)) λ diff -rq /nix/store/fh3hmfij0pgwl9fxba96wn8dxz69q73l-git-export /nix/store/wybf5dkiiilhqzz4vxqr3cag60m6dwh4-git-export
Only in /nix/store/fh3hmfij0pgwl9fxba96wn8dxz69q73l-git-export/.git: tags.17333
Only in /nix/store/wybf5dkiiilhqzz4vxqr3cag60m6dwh4-git-export/.git: tags.17419
```

That looks an awful lot like part of my git hooks that automatically generate tags. Sure enough:

```
~/src/bundix ((detached from fa9302f)) λ HOME=/homeless-shelter nix-prefetch-git https://github.com/bundler/bundler.git a2343c9eabf5403d8ffcbca4dea33d18a60fc157 --hash sha256 --leave-dotGit 2>/dev/null
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
20167f627ad30a90324a6d35b19f189672889fd9462f6df0988a6762b3d411b8

~/src/bundix ((detached from fa9302f)) λ HOME=/homeless-shelter nix-prefetch-git https://github.com/bundler/bundler.git a2343c9eabf5403d8ffcbca4dea33d18a60fc157 --hash sha256 --leave-dotGit 2>/dev/null
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
20167f627ad30a90324a6d35b19f189672889fd9462f6df0988a6762b3d411b8
```

I'm of the opinion that we should override `$HOME` in the `nix-prefetch-scripts` package, to prevent these kinds of problems.

Thoughts?

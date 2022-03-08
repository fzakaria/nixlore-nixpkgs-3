From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Tue, 08 Mar 2022 09:06:53 +0000
Message-ID: <8567.c1061557021@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1061557021
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if one were able to configure the way hash is computed for `.git`?

For example, to get the sha256 of a repo with `leaveDotGit=true`:

1. Compute the hash of the whole directory, excluding `.git`.
2. Get the checked-out commit (in git terms, that's what makes a repo "reproducible").
3. Combine both previous points to get the final hash.

So, as long as the directory contents match point 1, and git repo is checked out at the commit in point 2, we consider the build reproduced.

Obviously it's not 100% pure, but it would be OK for most projects that rely on the availability of the `.git` folder. A new option could be added to enable this behaviour. Something like `fakeDotGitHash=true`.

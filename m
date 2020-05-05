From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.8.10 -> 12.10.6
Date: Tue, 05 May 2020 13:40:42 +0000
Message-ID: <85293.c624061958@nixpkgs.nixlore.dev>
In-Reply-To: <85293@nixpkgs.nixlore.dev>
References: <85293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85293#issuecomment-624061958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vgo2nix fixes were merged upstream in https://github.com/nix-community/vgo2nix/pull/37 and an update to include these fixes in nixpkgs is being tracked in https://github.com/NixOS/nixpkgs/pull/86933.

The additional logging also gives us a clue about the issues that continue to exist even with the updated vgo2nix:

```
panic: Error processing import path "cloud.google.com/go/bigquery": nix-prefetch-git --fetch-submodules --url https://code.googlesource.com/gocloud --rev v1.0.1 failed:
Initialized empty Git repository in /run/user/1000/git-checkout-tmp-PDsLyn1o/gocloud/.git/
fatal: couldn't find remote ref refs/tags/v1.0.1
[...]
 * [new tag]           bigquery/v1.0.1       -> bigquery/v1.0.1
[...]
fatal: empty string is not a valid pathspec. please use . instead if you meant to match all paths
Unable to checkout refs/tags/v1.0.1 from https://code.googlesource.com/gocloud.
```
So appearantly this Google gocloud repository uses some strange branch naming scheme that is not correctly picked up by vgo2nix.

To work around this you can add "--keep-going" to all invocations of vgo2nix in the update script. I am not sure how it handles those dependencies that fail, but it doesn't seem to have an effect on the functionality. I am not sure if this hacky workaround should be committed even, but I uploaded a diff you can apply locally [here](https://pbb.lc/public/gitlab-update-keep-going.diff). 

I just ran some manual tests in a VM and pushing to a repository as well as looking at the admin dashboard works without errors in this case. I will have to test if upgrading an older GitLab state will cause any issues to say if the issues I had previously seen are still there.

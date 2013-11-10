From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add meta.platforms attribute to fbreader and libunibreak
Date: Sun, 10 Nov 2013 22:03:01 +0000
Message-ID: <1195.c28162170@nixpkgs.nixlore.dev>
In-Reply-To: <1195@nixpkgs.nixlore.dev>
References: <1195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1195#issuecomment-28162170
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's just to have a linear history. (And maybe save the merge commits for more significant changes, like merging stdenv-branch?)

I run `git merge origin/pr/PULL_NUM` and then `git pull --rebase` before push. Very easy.

To get pull requests under origin/pr/\* I use this little trick that I found on the net. Add this to ~/.gitconfig under the [alias] section:

```
pullify = config --add remote.origin.fetch '+refs/pull/*/head:refs/remotes/origin/pr/*'
```

Then run `git pullify` once in a repo that is forked from github. Then, whenever you fetch, git will also retrieve pull requests under origin/pr/*. Quite neat.

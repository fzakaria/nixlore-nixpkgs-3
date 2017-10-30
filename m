From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a branch-restore.sh script for restoring branches after accidental deletion
Date: Mon, 30 Oct 2017 17:19:33 +0000
Message-ID: <30976.c340518221@nixpkgs.nixlore.dev>
In-Reply-To: <30976@nixpkgs.nixlore.dev>
References: <30976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30976#issuecomment-340518221
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That checkout is inconvenient. I came up with this (`--dry-run` for testing):

```
git fetch origin

git for-each-ref refs/remotes/origin --format 'branch=%(refname:lstrip=3)' --shell |
    while read entry; do
        eval "$entry"
        if [ "$branch" != HEAD ] && [ "$branch" != master ]; then
           git push --dry-run origin "refs/remotes/origin/$branch:refs/heads/$branch"
        fi
    done
```

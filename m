From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Minor updates on mpv
Date: Sun, 20 Apr 2014 17:57:21 +0000
Message-ID: <2321.c40900610@nixpkgs.nixlore.dev>
In-Reply-To: <2321@nixpkgs.nixlore.dev>
References: <2321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2321#issuecomment-40900610
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to master.

@AndersonTorres: A tip regarding git and pull requests: instead of merging in upstream changes, try using rebase and force push. The result in less "clutter" from commits like "Merge remote-tracking branch 'upstream/master'". Example workflow:

```
$ git checkout -b my-topic
# hack, commit
$ git push -vu origin my-topic
# hack, commit
$ git fetch upstream
$ git rebase [-i] upstream/master
$ git push -f origin my-topic
```

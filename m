From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] dotnet.sdk: 2.2.6 -> 3.0.100
Date: Wed, 30 Oct 2019 10:23:41 +0000
Message-ID: <72257.c547832913@nixpkgs.nixlore.dev>
In-Reply-To: <72257@nixpkgs.nixlore.dev>
References: <72257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72257#issuecomment-547832913
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ezemtsov Hi, simply rebase the commit onto the current master and force-push it. You can then reopen the PR.

I'd do something like

    git fetch --all
    git pull --rebase upstream master --autostash
    git push --force

This presupposes that I call the NixOS/nixpkgs remote by the name of upstream

```
% git remote -v
origin  git@github.com:jdanekrh/nixpkgs.git (fetch)
origin  git@github.com:jdanekrh/nixpkgs.git (push)
upstream        git://github.com/NixOS/nixpkgs.git (fetch)
upstream        git://github.com/NixOS/nixpkgs.git (push)
```

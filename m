From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drone-server: init
Date: Wed, 03 Mar 2021 22:52:47 +0000
Message-ID: <73971.c790130012@nixpkgs.nixlore.dev>
In-Reply-To: <73971@nixpkgs.nixlore.dev>
References: <73971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73971#issuecomment-790130012
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error on every build, using the drone-exec-runner package linked above:
```
+ git init
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch <name>
hint:
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m <name>
Initialized empty Git repository in /tmp/drone-3wNQW6gz5vVqH4j9/drone/src/.git/
+ git remote add origin https://github.com/pinpox/test-drone-ci.git
+ git fetch  origin +refs/heads/main:
fatal: unable to access 'https://github.com/pinpox/test-drone-ci.git/': Could not resolve host: github.com
```
I found a few related issues, e.g. https://github.com/drone-plugins/drone-git/issues/67#issuecomment-378268813 But the fixes all reference docker settings. Do you need any specific network settings for it to work? Not sure where or to what I should set `DRONE_RUNNER_NETWORKS=` or `DRONE_NETWORK` here. @Mic92 I couldn't find anything related in your configs

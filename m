From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Sun, 17 Jul 2016 23:55:00 +0000
Message-ID: <16983.c233211657@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-233211657
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no, all VM installer tests are affected. I thought I was going insane first... So the problem seems to be that when building from a git repo, during VM evaluation time the values are as follows:

```
trace: revision: 08fe395
trace: version: 16.09.git.08fe395
trace: lib.nixpkgsVersion: 16.09pre-git
```

But at nixos-install time they are:

```
machine# trace: lib.nixpkgsVersion: 16.09.git.08fe395
machine# trace: revision: master
machine# trace: version: 16.09.git.08fe395
```

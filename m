From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] faker: 0.0.4 -> 0.7.17 (and related changes)
Date: Mon, 10 Jul 2017 21:19:07 +0000
Message-ID: <27106.c314248917@nixpkgs.nixlore.dev>
In-Reply-To: <27106@nixpkgs.nixlore.dev>
References: <27106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27106#issuecomment-314248917
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not even aware of the PR functionality :)

I have two aliases in my `~/.gitconfig`:

```
prup = "!f() { git fetch upstream pull/${1}/head:pr-${1}; git checkout pr-${1}; }; f"
undo = reset HEAD~1 --mixed
```

Then I do this in my nixpkgs

```
git prup 27106
git undo # Repeat until all commits from PR are undone
nox-review wip
```

`nox-review wip` seems to work while `nox-review pr 27106` does not...

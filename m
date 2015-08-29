From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: 2.2.5 -> 2.3.6
Date: Sat, 29 Aug 2015 15:10:02 +0000
Message-ID: <9174.c135997272@nixpkgs.nixlore.dev>
In-Reply-To: <9174@nixpkgs.nixlore.dev>
References: <9174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9174#issuecomment-135997272
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this would work:

```
  spyder = callPackage ../applications/science/spyder {
    rope = if isPy3k then null else rope;
  };
```

but it didn't:

```
$ time nox-review wip --against HEAD~1
error: while querying the derivation named ‘spyder-2.3.6’:
while evaluating the attribute ‘propagatedNativeBuildInputs’ of the derivation ‘spyder-2.3.6’ at /home/bfo/proj/code/forks/nixpkgs/pkgs/development/python-modules/generic/default.nix:65:3:
undefined variable ‘rope’ at /home/bfo/proj/code/forks/nixpkgs/pkgs/top-level/python-packages.nix:13276:37
```

From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix imperative containers
Date: Mon, 08 Oct 2018 00:59:30 +0000
Message-ID: <47917.c427701721@nixpkgs.nixlore.dev>
In-Reply-To: <47917@nixpkgs.nixlore.dev>
References: <47917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47917#issuecomment-427701721
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I am verifying this PR, and it looks like the regression test could be failing to test the regression?

```
git revert 3624bb536244ea99f9f9a6d18ff00bbe4a5204af
time nix-build nixos/tests/containers-imperative.nix
```

And part of the log:

```
- machine: must succeed: nix-instantiate -E 'derivation { name = "empty"; builder = "false"; system = "false"; }'
    machine# [31;1mwarning:[0m you did not specify '--add-root'; the result might be removed by the garbage collector
    machine: exit status 0
```
![image](https://user-images.githubusercontent.com/132835/46589074-c4680000-ca73-11e8-8a0d-3d757c2e690d.png)

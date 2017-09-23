From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oslo-config: fix build
Date: Sat, 23 Sep 2017 13:26:13 +0000
Message-ID: <29602.c331635934@nixpkgs.nixlore.dev>
In-Reply-To: <29602@nixpkgs.nixlore.dev>
References: <29602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29602#issuecomment-331635934
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu sometimes you need to clear `~/.nox` when that happens. I use my own script, [niff](https://github.com/FRidh/niff), to determine what packages were changed.

You could run e.g. `niff pr 29602` in which case it compares your branch to the branch the PR is made against. Therefore, don't forget to rebase.

To also build the changes
```
nix-shell -p niff # its available in unstable and 17.09
nix-build -k $(niff pr 29602 --output=attrs)
```

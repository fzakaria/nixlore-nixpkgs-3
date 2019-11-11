From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.awkward1: init at 0.1.28
Date: Mon, 11 Nov 2019 21:59:42 +0000
Message-ID: <73212.c552635817@nixpkgs.nixlore.dev>
In-Reply-To: <73212@nixpkgs.nixlore.dev>
References: <73212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73212#issuecomment-552635817
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, a following check:
```
grep -Er '[a-z]_[0-9]+ = callPackage'  pkgs/top-level/python-packages.nix 
grep -Er '[a-z][0-9]+ = callPackage'  pkgs/top-level/python-packages.nix
```
seems to indicate that if we want to maintain consistency, I should be instead renaming the attributes from`awkward_{0,1}` to `awkward{0,1}` despite the different convention currently preferred in the all-packages.nix

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restore ability to build Nix from a git checkout
Date: Sat, 17 Mar 2018 01:59:51 +0000
Message-ID: <37201.c373886229@nixpkgs.nixlore.dev>
In-Reply-To: <37201@nixpkgs.nixlore.dev>
References: <37201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37201#issuecomment-373886229
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can still override source I believe:
```
nix-build -E 'with import <nixpkgs> {}; nixUnstable.overrideAttrs (o: {
  src = fetchFromGitHub {
    owner = "NixOS";
    repo = "nix";
    rev = "a6c0b773b72d4e30690e01f1f1dcffc28f2d9ea1";
    sha256 = "0i8wcblcjw3291ba6ki4llw3fgm8ylp9q52kajkyr58dih537346";
  };
  fromGit = true;
})'
```

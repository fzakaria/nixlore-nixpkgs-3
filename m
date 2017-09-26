From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Selecting python interpreter in PyCharm is slow
Date: Tue, 26 Sep 2017 17:03:43 +0000
Message-ID: <29803.c332266911@nixpkgs.nixlore.dev>
In-Reply-To: <29803@nixpkgs.nixlore.dev>
References: <29803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29803#issuecomment-332266911
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `nix-build` to build whatever expression you use to create an environment. E.g., if you have a `env.nix` with
```
with import <nixpkgs> {};

python3.withPackages(ps: with ps; [
  numpy
  notebook
])
```
then you could run `nix-build env.nix -o myenv` and then it will create a link at `myenv`. This link you can then use in PyCharm.

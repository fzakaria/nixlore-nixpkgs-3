From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add checkPhase for pipenv
Date: Wed, 13 Nov 2019 18:36:02 +0000
Message-ID: <73349.c553541073@nixpkgs.nixlore.dev>
In-Reply-To: <73349@nixpkgs.nixlore.dev>
References: <73349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73349#issuecomment-553541073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `pipenv` wants to write to the directory it gets in some cases, but `${wheel.src}` is a path in `/nix/store`, which isn't writable. To get around this:
```
cp -r --no-preserve=mode ${wheel.src} $PWD/wheel-src
$out/bin/pipenv install $PWD/wheel-src
```

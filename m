From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build libgda on darwin due to itstool error
Date: Wed, 20 Nov 2019 11:06:19 +0000
Message-ID: <73762.c555955571@nixpkgs.nixlore.dev>
In-Reply-To: <73762@nixpkgs.nixlore.dev>
References: <73762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73762#issuecomment-555955571
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! Changing the shebang to `/usr/bin/env` fixes it.

```
$ head -n1 `which itstool`
#!/usr/bin/env /nix/store/721drf5czkl3pr0d5993fxl3dsaivdca-python3-3.7.5-env/bin/python -s
```

All work fine:
```
$ zsh -c itstool
$ bash -c itstool
$ fish -c itstool
```

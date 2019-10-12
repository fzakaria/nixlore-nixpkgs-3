From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-iconv does not build using a custom store location
Date: Sat, 12 Oct 2019 23:24:28 +0000
Message-ID: <70856.c541369239@nixpkgs.nixlore.dev>
In-Reply-To: <70856@nixpkgs.nixlore.dev>
References: <70856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70856#issuecomment-541369239
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like a bug I originally introduced in Nix. The sandbox-fallback logic was not correctly handling things. This patch should resolve the issue:

https://patch-diff.githubusercontent.com/raw/NixOS/nix/pull/3144.patch

Successfully got it working with:

```
$ su - ubuntu
$ cd ~/nix-2.3
$ curl https://patch-diff.githubusercontent.com/raw/NixOS/nix/pull/3144.patch | patch -p1
$ make
$ sudo make install # password "ubuntu"
$ nix-env -i glibc-iconv
```

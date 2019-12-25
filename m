From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver update to 0.26
Date: Wed, 25 Dec 2019 08:07:41 +0000
Message-ID: <76464.c568862219@nixpkgs.nixlore.dev>
In-Reply-To: <76464@nixpkgs.nixlore.dev>
References: <76464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76464#issuecomment-568862219
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked again and the "source" from the github release doesn't actually contain the source code for `geckodriver` but just the files from the repo. So I don't know of a way of getting the source without cloning the megarepo.

I stumbled across this blog post where the problem of cloning mozilla-central is discussed - https://geekyshacklebolt.wordpress.com/2018/02/14/how-to-clone-a-large-mercurial-repository/

The mozilla megarepo is about 40gb to clone so that isn't an option and because mercurial doesn't support shallow clones, it seems the only option left is to package the binary.

```
[matt@nixos:~/nixpkgs]$ ls /tmp/nix-build-geckodriver-0.26.0-vendor.drv-0/source/
CODE_OF_CONDUCT.md  CONTRIBUTING.md  ISSUE_TEMPLATE.md  README.md
```

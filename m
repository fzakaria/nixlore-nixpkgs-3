From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler: hash mismatch of source
Date: Fri, 20 Feb 2015 09:05:57 +0000
Message-ID: <6326.c75208280@nixpkgs.nixlore.dev>
In-Reply-To: <6326@nixpkgs.nixlore.dev>
References: <6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6326#issuecomment-75208280
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update on this issue, I just reproduced the bug on my machine. _This time the output hash was different_ from the first time I tried:

```
output path ‘/nix/store/p65pkq14sdjb6vq7clpwyv3qqj7x9718-bundler-a2343c9’ should have r:sha256 hash ‘1l4r55n1wzr817l225l6pm97li1mxg9icd8s51cpfihh91nkdz68’, instead has ‘1fywz0m3bb0fmcikhqbw9iaw67k29srwi8dllq6ni1cbm1xfyj46’
building path(s) ‘/nix/store/04h4awa2x6v697kfpdzbbzkr3q2r45ga-gon-5.0.1.gem’
cannot build derivation ‘/nix/store/l248881kizq0wm296syb0g0ck0rpfppg-ruby-2.1.3-p0-bundler-HEAD.drv’: 1 dependencies couldn't be built
```

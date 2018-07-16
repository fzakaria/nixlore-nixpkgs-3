From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom black video on NixOS
Date: Mon, 16 Jul 2018 16:20:09 +0000
Message-ID: <41203.c405303387@nixpkgs.nixlore.dev>
In-Reply-To: <41203@nixpkgs.nixlore.dev>
References: <41203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41203#issuecomment-405303387
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just had meeting call and didn't experience this issue. I'm using `zoom-us` from nixpkgs-unstable now. You may try it like this:
```
$ nix-env -if channel:nixpkgs-unstable -A zoom-us -p ~/zoom-us-nix-profile
```
and then launch using `~/zoom-us-nix-profile/bin/zoom-us`. I hope @tadfisher fixed remaining bits of GLIBC incompatibility, so you may try that even if you are on 18.03

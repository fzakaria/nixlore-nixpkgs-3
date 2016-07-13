From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awscli: backport 1.10.1 -> 1.10.46 to 16.03
Date: Wed, 13 Jul 2016 16:06:03 +0000
Message-ID: <16924.c232403693@nixpkgs.nixlore.dev>
In-Reply-To: <16924@nixpkgs.nixlore.dev>
References: <16924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16924#issuecomment-232403693
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, on 16.03 and master, the following derivations don't build with or without this change:

```
  /nix/store/vpnlj2p512lxwqdrgmrpr2xhd6p8pn5z-python2.7-boto3-1.2.2.drv
  /nix/store/ir563abgahncw9zqz9gl4z4dpsw5f80f-python2.7-aws-shell-0.1.0.drv
  /nix/store/j30snqmk0ya21yzl5pjkqzlr544895rf-python3.5-boto3-1.2.2.drv
```

but is triggering the travis failure. Because the problems exist in master, I definitely don't want to be fixing it in this PR.

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: specify a default locker
Date: Fri, 04 Jan 2019 17:35:03 +0000
Message-ID: <53404.c451512860@nixpkgs.nixlore.dev>
In-Reply-To: <53404@nixpkgs.nixlore.dev>
References: <53404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53404#issuecomment-451512860
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support the idea of setting a default screen locker. But i'm not sure `i3lock-fancy` is a good default choice since it has a rather large closure size. Here's `nix path-info -S` closure size for some screen locker packages:

```
slock-1.4              29379808
xlockmore-5.56         45961680
i3lock-2.10            70629384
i3lock-fancy-unstable-2017-12-14_rev3734fba   110151208
xsecurelock-1.1       433157808
```

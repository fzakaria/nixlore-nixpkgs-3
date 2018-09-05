From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some applications are missing icons in gnome-shell activity and dock (not reproducible in a fresh account)
Date: Wed, 05 Sep 2018 21:17:52 +0000
Message-ID: <45935.c418884665@nixpkgs.nixlore.dev>
In-Reply-To: <45935@nixpkgs.nixlore.dev>
References: <45935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45935#issuecomment-418884665
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will remove my previous comment. So, i fixed the problem on both computers. What fixed it was upgrading to 18.09 (this itself did not fix the icons) and then executing
```ShellSession
nix-env -u '*'
```
This was quite strange, because VLC and some other affected applications were not updated, but all icons got fixed.

Downgrading back to 18.03, while keeping applications installed with `nix-env -i`, did not make the icons disappear.

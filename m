From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git: fails with rev containing "/"
Date: Thu, 17 Mar 2016 18:17:33 +0000
Message-ID: <13921.c198012423@nixpkgs.nixlore.dev>
In-Reply-To: <13921@nixpkgs.nixlore.dev>
References: <13921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13921#issuecomment-198012423
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joelmo That fails:

```
$ nix-prefetch-git --rev emacs-25 --url git://git.sv.gnu.org/emacs.git
Bad commit hash or bad reference.
```

I am getting around this by looking up the SHA for the remote branch. This works, but requires an extra step.

```
$ nix-prefetch-git --rev 9094304a9c109495bf2212a713df1b07270d15cd --url git://git.sv.gnu.org/emacs.git
Initialized empty Git repository in /private/var/folders/8k/bl8cjsgx2hn19vwkwg467s0h000_9s/T/git-checkout-tmp-peSmS4W2/emacs-9094304/.git/
...
```

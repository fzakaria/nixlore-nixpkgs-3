From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assertion failed in emacs-24/default.nix
Date: Fri, 21 Aug 2015 10:39:04 +0000
Message-ID: <9385.c133370196@nixpkgs.nixlore.dev>
In-Reply-To: <9385@nixpkgs.nixlore.dev>
References: <9385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9385#issuecomment-133370196
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You asking emacs to build itself with both gtk2 and gtk3.
Try

```
packageOverrides = pkgs: {
  emacs = pkgs.emacs.override {
    withGTK2 = false;
    withGTK3 = true;
  };
};
```

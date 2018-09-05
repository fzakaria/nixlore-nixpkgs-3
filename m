From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setxkbmap: broken zsh completion
Date: Wed, 05 Sep 2018 20:38:01 +0000
Message-ID: <46025.c418873127@nixpkgs.nixlore.dev>
In-Reply-To: <46025@nixpkgs.nixlore.dev>
References: <46025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46025#issuecomment-418873127
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it on `18.09beta53.dea9a04ae6f (Jellyfish)` with ZSH 5.6 (and `oh-my-zsh` inside which shouldn't be relevant).

I just had a short look through the commit log of `zsh` and the code is quit old, did it work before for you? (I'm just using `setxkbmap` in some personal shell scripts and quite rarely directly, so I can't tell if the completionactually worked). However the code of the completion in my `/run/current-system` seems quite broken for NixOS as it tries to search `/usr` directories, a behavior that should be patched accordingly.

I can try to fix it (didn't find further related issues ATM, let's see)...

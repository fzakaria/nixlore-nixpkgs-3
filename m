From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Fri, 22 Jul 2016 21:22:47 +0000
Message-ID: <16273.c234660188@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-234660188
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://reviewable.io/lgtm.png

I'd like @garbas to take one final look on the points about unfree, but I'd say merge it.

---

Review status: all files reviewed at latest revision, 4 unresolved discussions.

---

_[nixos/modules/services/continuous-integration/gocd-agent/default.nix, line 191 [r6]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJSCmy3XSjU8-vzDTV:-KNJSCmzFcNZMciAb4Fs:-1126768364) ([raw file](https://github.com/nixos/nixpkgs/blob/ec9ff07fd5c14c99e9b0e75fc310be9c6a4f21f1/nixos/modules/services/continuous-integration/gocd-agent/default.nix#L191)):_

>  if ! test -f ~/.nixpkgs/config.nix; then
>           mkdir -p ~/.nixpkgs/
>           echo "{ allowUnfree = true; }" > ~/.nixpkgs/config.nix
> fi

It strikes me this should be turned on / off based on an agent configuration variable, given some of the politics around allowing unfree.

---

_[nixos/modules/services/continuous-integration/gocd-server/default.nix, line 65 [r6]](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-KNJRaNu1XUJ9lCCPxlU:-KNJRaNvZ2kMu-P89wSu:-524507473) ([raw file](https://github.com/nixos/nixpkgs/blob/ec9ff07fd5c14c99e9b0e75fc310be9c6a4f21f1/nixos/modules/services/continuous-integration/gocd-server/default.nix#L65)):_

> which the Go.CD server java archive resides.

Nit: this is also where the agent will clone repositories and perform compilation / build work.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/16273#-:-KNJU5ak5gvrpohKNIxK:360444045)_

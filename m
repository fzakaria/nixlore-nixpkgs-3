From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: circleci-cli
Date: Wed, 18 Sep 2019 23:46:46 +0000
Message-ID: <69047.c532908442@nixpkgs.nixlore.dev>
In-Reply-To: <69047@nixpkgs.nixlore.dev>
References: <69047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69047#issuecomment-532908442
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relaying what I said on IRC:

- If you want to update it in nixpkgs you should edit the expression in nixpkgs directly
- And it seems that the package didn't have any dependencies before, so updating just the source won't work, you also need to make its dependencies available
- If the package has a go.mod file, check out kalbasit's blog on how to use buildGoModule for this: https://kalbas.it/2019/03/17/announcing-the-new-golang-infrastructure-buildgomodule/
- Otherwise check https://github.com/kamilchm/go2nix
```

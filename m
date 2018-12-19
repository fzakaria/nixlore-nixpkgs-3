From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ansible py3
Date: Wed, 19 Dec 2018 16:39:26 +0000
Message-ID: <49764.c448661429@nixpkgs.nixlore.dev>
In-Reply-To: <49764@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764#issuecomment-448661429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ansible` and `ansible-lint` are applications, first and foremost.
> They should stay visible in `all-packages.nix`

That's absolutely possible by adding e.g.
```
anisble = with python3.pkgs; toPythonApplication ansible;
```
to `all-packages.nix`.

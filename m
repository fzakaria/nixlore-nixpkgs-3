From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Tue, 12 Nov 2019 05:45:11 +0000
Message-ID: <73254.c552744212@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-552744212
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> try doing `nix-shell --pure --run 'unset PYTHONPATH; pipenv install requests'

Fantastic, this does in fact solve the problem!

So the fix is:
* take the `nixos-19.09` branch
* cherry-pick https://github.com/NixOS/nixpkgs/pull/71656
* cherry-pick https://github.com/NixOS/nixpkgs/pull/71800
* prepend `unset PYTHONPATH;` to pipenv install

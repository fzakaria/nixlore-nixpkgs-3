From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellFiles: init
Date: Wed, 31 Jul 2019 08:25:08 +0000
Message-ID: <65211.c516750162@nixpkgs.nixlore.dev>
In-Reply-To: <65211@nixpkgs.nixlore.dev>
References: <65211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65211#issuecomment-516750162
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative solution would be to have the hook introduce shell functions such that the `postInstall` becomes something like:
```bash
installManPage contrib/man/exa.1
installShellCompletion --bash --name exa contrib/completions.bash
installShellCompletion --fish --name exa.fish contrib/completions.fish
installShellCompletion --zsh --name _exa contrib/completions.zsh
```
I.e., without needing to introduce new attributes in the derivation.

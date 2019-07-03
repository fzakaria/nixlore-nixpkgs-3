From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lsb-release: Fix/replace with a custom Bash script
Date: Wed, 03 Jul 2019 21:52:09 +0000
Message-ID: <64258.c508267483@nixpkgs.nixlore.dev>
In-Reply-To: <64258@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258#issuecomment-508267483
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the newline is no problem. It's only different.

What I meant is that this is caused by the shell, not by the program (`lsb_release`):

```
$ lsb_release -a
No LSB modules are available.
Distributor ID:	NixOS
Description:	NixOS 19.03.git.50e5e3a (Koi)
Release:	19.03.git.50e5e3a
Codename:	koi

$ PS1='\[\033[1;32m\][nix-shell:\w]\$\[\033[0m\] '
$ lsb_release -a
No LSB modules are available.
Distributor ID:	NixOS
Description:	NixOS 19.03.git.50e5e3a (Koi)
Release:	19.03.git.50e5e3a
Codename:	koi
$ 
```

The prompt is configured to print an additional newline (via `PS1`, I did initially miss that, when I had a look).

So the output should actually be identical now (apart from the actual values of course).

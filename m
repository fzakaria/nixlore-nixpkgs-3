From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Use the default privilege separation dir (/var/empty)
Date: Fri, 15 Jul 2016 12:05:56 +0000
Message-ID: <16966.c232935086@nixpkgs.nixlore.dev>
In-Reply-To: <16966@nixpkgs.nixlore.dev>
References: <16966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16966#issuecomment-232935086
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken OpenSSH's build:

```
(umask 022 ; ./mkinstalldirs /var/empty)
mkdir /var
mkdir: cannot create directory '/var': Permission denied
mkdir /var/empty
mkdir: cannot create directory '/var/empty': No such file or directory
** inst
make: *** [Makefile:304: install-files] Error 
```

EDIT: oh, this was already reverted: https://github.com/NixOS/nixpkgs/commit/2ad0a84751c64ca30e06ea3d591660b841a3778f

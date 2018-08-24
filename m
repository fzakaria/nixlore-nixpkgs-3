From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3 man & doc
Date: Fri, 24 Aug 2018 02:34:59 +0000
Message-ID: <27068.c415632968@nixpkgs.nixlore.dev>
In-Reply-To: <27068@nixpkgs.nixlore.dev>
References: <27068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27068#issuecomment-415632968
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A year later, what's the verdict?

Have we seen situations where the helper would be required? Should this be merged?

Though, I'm not sure the helper is right.

 * I don't think it handles compressed (`$x.1.gz`) man pages?
 * I don't think it handles non-standard (other than 0-9) manpages

```
~/.../nixos/tests $ nix-locate -r 'man/man' | cut -d'/' -f6-7 | sort -u | grep ^man/
man/man
man/man0p
man/man1p
man/man1x
man/man3p
man/manm
man/mann
man/mant
man/manx
```

While I can understand the value of the helper, I'm not sure the implementation fills the role (yet).

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Tue, 21 Feb 2017 01:55:10 +0000
Message-ID: <20726.c281223466@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-281223466
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tested reverting 'openssl-steam' and adding the 32-bit openssl from nixpkgs `LD_PRELOAD` (in the steam /etc/profile).  This causes the steam client to immediately load the version with engine support, and fixes the crash w/ mesa.

Doing this results in a bunch of spam like:

```
ERROR: ld.so: object '/home/david/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
```

@FRidh @yochai The PR is #23034.  Would you mind testing it with the games you were having trouble with?

Does anyone have a better idea of how to inject the library into the steam client without impacting child processes?  Unfortunately we can't use `patchelf` on the steam client elf, or steam will detect tampering and replace it.

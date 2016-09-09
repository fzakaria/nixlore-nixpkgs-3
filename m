From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libiconv-osx is borken on macOS 10.12 Sierra
Date: Fri, 09 Sep 2016 12:31:25 +0000
Message-ID: <18461.c245899645@nixpkgs.nixlore.dev>
In-Reply-To: <18461@nixpkgs.nixlore.dev>
References: <18461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18461#issuecomment-245899645
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry for being unclear, the error message is slightly different in ld64, but look for this block:
``` c
    if ( symtab != nullptr ) {
        if ( symtab->symoff() < _linkeditStartOffset )
            throwf("malformed mach-o, symbol table not in __LINKEDIT");
        if ( symtab->stroff() < _linkeditStartOffset )
            throwf("malformed mach-o, symbol table strings not in __LINKEDIT");
    }
```
That's a new block that was added pretty recently to the public `ld64` sources in 10.11. See https://github.com/tpoechtrager/cctools-port/commit/05d1a0ab92a9b87cc6896092bbaa4f71d4067b01 for the diff that adds it to the `cctools-port` project we use in nixpkgs. The wording isn't identical, but we definitely have stuff in nixpkgs that triggers that error message today. I know because I tried upgrading a few weeks ago to the latest `cctools-port` and ran into that error message. I haven't had time to look into it yet, but I'm guessing the two are related. I know you checked it manually, but perhaps it's only certain binaries/libraries that fail the check? All I know is that when I upgraded to the latest `cctools-port`, I got a failure when bootstrapping the `stdenv` and decided to figure it out later.

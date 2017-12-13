From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Wed, 13 Dec 2017 20:41:59 +0000
Message-ID: <11698.c351515739@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-351515739
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej True! Thanks. I thought that it won't break in case when executable only needs libc, but I forgot about ELF interpreter which is also inside Nix store.

> There is a third party utility to prevent garbage collection of dependencies of an arbitrary path by registering an appropriate GC root; it was announced this autumn but I forgot its name.

It probably won't track `cp`, `mv`, or `tar`. Even if Nix garbage collector were to recursively scan `/` for these binaries on each run, it would still GC dependencies of binaries on network shares or unmounted file systems.

These executables should probably be treated as ephemeral.

> `raco exe --gui` may add RUNPATH with the paths to the directories with GUI libraries.

Meaning, wrap `raco`? I agree, that would be much more maintainable than a direct patch, especially given that Racket 7 (on top of Chez) will be released relatively soon.

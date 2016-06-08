From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SML/NJ does not compile on Mac
Date: Wed, 08 Jun 2016 01:33:38 +0000
Message-ID: <16018.c224463084@nixpkgs.nixlore.dev>
In-Reply-To: <16018@nixpkgs.nixlore.dev>
References: <16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16018#issuecomment-224463084
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need people with more invested in the darwin architecture to weigh in.

The problem is this:

```
$ file /usr/lib/libSystem.dylib 
/usr/lib/libSystem.dylib: Mach-O universal binary with 2 architectures
/usr/lib/libSystem.dylib (for architecture x86_64): Mach-O 64-bit dynamically linked shared library x86_64
/usr/lib/libSystem.dylib (for architecture i386):   Mach-O dynamically linked shared library i386
```

vs.

```
$ file /nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/libSystem.dylib
/nix/store/d6pmsgblamr0wfvpdzikv8xnlfs5sjym-Libsystem-osx-10.9.5/lib/libSystem.dylib: Mach-O 64-bit dynamically linked shared library x86_64
```

I could not find an easy way to change the `nixpkgs` `libSystem` to target `i386` as well as `x86_64`, which leaves me with a nasty if expedient solution: link with `/usr/lib/libSystem.dylib` where needed.

I've done this [here](https://github.com/acowley/nixpkgs/commit/160122f049e8b307315ae9d6248f9b4326b5d176) and can open a PR if @copumpkin, @pikajude, or someone else with The Knowledge can chime in. It may be the wrong solution, but it gets `smlnj` working on darwin again.

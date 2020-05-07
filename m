From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Thu, 07 May 2020 10:37:17 +0000
Message-ID: <55276.c625173367@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-625173367
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha; but further in the thread it reads:

https://sourceware.org/legacy-ml/libc-help/2016-12/msg00008.html


> in general it is not possible to update glibc safely because it
> consists of multiple shared libs without stable abi between them
> and the update cannot be done atomically, with runtime loaded
> components even atomic file system update does not help: existing
> process with old libc may load a new libc component after the
> update (even if the loaded module has stable abi, it may depend
> on a not yet loaded libc component that does not).

> the safe way to implement extensible libc behaviour is to have it
> in a separate component (daemon) with stable interface (name lookup
> protocol) that survives independent updates of the two sides
> (you only need to make sure that the daemon is not loading libc
> components during libc update and that it can reexec itself without
> dropping connections for daemon update).

> **which is a long way to say that i think nss modules should support
nscd and sssd should be fixed to work with it.**

(emphasis mine)

Which is exactly what we're doing.

I'm just leaving these comments here for historical context in case somebody stumbles over this issue too

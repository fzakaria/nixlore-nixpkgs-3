From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Fri, 15 Jun 2018 13:21:39 +0000
Message-ID: <41935.c397618055@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#issuecomment-397618055
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem is that the `static` outputs aren't included by default, so anything wanting to build statically needs to add their entire dependency closure manually (see e.g. `git grep '\<glibc.static\>' ` for the gore).

On a side note, in this age where executables are PIE anyway for hardening reasons, what is actually different (with regards to code generation) in shared objects compared to static objects? There's a project (https://github.com/endrazine/wcc) which claims to be able to "[...] to 'unlink' (undo the work of a linker) ELF binaries, either executables or shared libraries, back into relocatable shared objects.". I wonder if that would work as a modern day replacement of getting each and every build system of every single package build both static and dynamic libs correctly?

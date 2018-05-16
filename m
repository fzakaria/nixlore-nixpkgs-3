From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 17:32:12 +0000
Message-ID: <40598.c389602163@nixpkgs.nixlore.dev>
In-Reply-To: <40598@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#issuecomment-389602163
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig The fixup of the runtime dependencies is something I am not sure about anymore. From the nixpkgs manual:
> All packages within the runtimeDependencies environment variable are unconditionally added to executables, which is useful for programs that use dlopen(3) to load libraries at runtime.

So I am basically breaking this use case - they are not added unconditionally, but only when the .so is needed. I could introduce a new variable, or do you see any way to fix my use case? To elaborate my use case more clearly:

### My use case

I have a package (Citrix icaclient) that is distributed in binary form only, and that has a lot of .so and executable files. So instead of calling `patchelf` for every file with the correct packages, this hook seems to automate this work by giving it a list of all packages that **could** contain the .so files, so the rpath for each individual file is built on the dependencies a file needs.

The only other location where `runtimeDependencies` is used seems to be cudatoolkit, but the package doesn't add this hook so I guess it's never run anyway.

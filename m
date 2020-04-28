From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use Open Watcom to build VirtualBox BIOS
Date: Tue, 28 Apr 2020 09:10:35 +0000
Message-ID: <85772.c620481437@nixpkgs.nixlore.dev>
In-Reply-To: <85772@nixpkgs.nixlore.dev>
References: <85772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85772#issuecomment-620481437
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but watcom codepath currently isn't used anywhere in nixpkgs, so we won't notice sudden breakages. WDYT about building it with this by default, or at least adding a `lowPrio` variant of it into `all-packages.nix`?

It's currently pulled in as a dependency of VirtualBox. OfBorg has built VBox with Open Watcom:

See: https://logs.nix.ci/?key=nixos/nixpkgs.85772&attempt_id=dc503e7c-8d77-4539-aaba-7a377929a231
> Checking for Open Watcom: found version 1.9, OK.

I think the confusion stems from this change:

> + , enableAltBiosSources ? false # Avoids pulling in Open Watcom as a dependency

I chose the comment poorly, because it meant that setting this option to `false` avoids pulling in the dependency. Will change.

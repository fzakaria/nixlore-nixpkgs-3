From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux depends on utillinux
Date: Sat, 05 Sep 2020 18:36:26 +0000
Message-ID: <65363.c687646415@nixpkgs.nixlore.dev>
In-Reply-To: <65363@nixpkgs.nixlore.dev>
References: <65363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65363#issuecomment-687646415
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still important to me

In #86208, we partially fix the issue by replacing `utillinux` with `utillinuxMinimal`. But seems this issue is missed by them, @arianvp @flokli

I still think we should better totally remove utillinux as dependency **if it works**, because even in currently latest [docs](https://www.kernel.org/doc/html/v5.9-rc3/process/changes.html),
> util-linux is under `System utilities` in docs instead of `Kernel compilation`. The derivation is to build the kernel image only.

Note that in docs, `utillinux` is in parallel with `e2fsprogs` and `jfsutils`, which are obviously not kernel compilation dependencies.

From: "Robertof" <Robertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 4.2.0 -> 5.0.0
Date: Sat, 09 May 2020 14:45:29 +0000
Message-ID: <86291.c626186802@nixpkgs.nixlore.dev>
In-Reply-To: <86291@nixpkgs.nixlore.dev>
References: <86291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86291#issuecomment-626186802
X-GitHub-Login: Robertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

thanks for this!
I have had some issues when using a local `nixpkgs` checkout with this PR applied and trying to switch to a system configuration with `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` enabled.

I have investigated it a bit and here are my findings:

When enabling the `emulatedSystems` option, a special overridden version of the QEMU package is built which has the following hardcoded flags:

https://github.com/NixOS/nixpkgs/blob/655649ecff3c9831ed463826e6912df3df2d7e72/lib/systems/default.nix#L96-L109

This sets, in my case, `--target-list=aarch64-linux-user`.

Since at least 2019, QEMU [disables the guest agent](https://git.qemu.org/?p=qemu.git;a=commit;f=configure;h=a51259059503a197dd8fbc152786cbacf3127bbb) when no system emulation is required, and I am fairly certain this is what happens when passing a target which ends with `-user`. However, this package always exports the guest agent as an output:

https://github.com/NixOS/nixpkgs/blob/85aafb5ed958e71fd2c073acf99b37ea88f65584/pkgs/applications/virtualization/qemu/default.nix#L74

This causes my build to fail during the `fixup` phase, as it's expecting a binary in the `ga` output directory. I fixed it by temporarily removing the `ga` output, but I'm unsure if my issues derive from something I am doing wrong or if this is an actual problem.

Moreover, I am not sure what would be the best (and most idiomatic) way to solve this. What do you think?

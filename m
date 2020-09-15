From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Tue, 15 Sep 2020 12:35:58 +0000
Message-ID: <75079.c692685665@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-692685665
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I guess, in part, I'm asking because I wanted to figure out whether it's currently possible at all.

But! The `hardware.opengl.enable` creates an additional symlink which, as the shellHook option demonstrates, is not absolutely required? With the shellHook, the minimal global configuration is to modprobe the kernel module, and to add the systemd unit for control devices. So, if `pytorchWithCuda` could propagate the paths to `mkShell`, we could modify even less of global state. 

Afaiu, when nixpkgs ships _applications_, it uses `buildFHSEnv` or `patchelf` to solve dynamic linking problems. And libraries? When I say in `shell.nix` that I want to use a certain library (e.g. pytorch), what are other expected uses, if not to be able to search and dynamically link?  Do I understand it right that `mkDerivation` mechanism does not allow this? Are there some "less pure" mechanisms that would?

Thanks!

From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvmi: fix libxenctrl dynamic loading
Date: Tue, 04 Sep 2018 07:54:44 +0000
Message-ID: <45865.c418275250@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865#issuecomment-418275250
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the info, @xeji! I didn't know about `autoPatchelfHook`.
I looked at a ton of packages that use it, but can't get it to work for `libvmi`.

What I did so far:
- Add `autoPatchelfHook` to the `nativeBuildInputs`
- Add `xen` (which contains the missing `libxenctrl.so`) to the `runtimeDependencies`
- Set `dontPatchELF` to either `true` or `false`

However, the resulting ELF doesn't even have an `rpath` and the `runpath` shows no notice of `xen`. Do you know what I'm doing wrong here?

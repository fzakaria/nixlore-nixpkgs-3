From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: init at 0.3.1
Date: Wed, 01 Jan 2020 01:54:19 +0000
Message-ID: <76759.rc362298244@nixpkgs.nixlore.dev>
In-Reply-To: <76759.rc362297140@nixpkgs.nixlore.dev>
References: <76759@nixpkgs.nixlore.dev> <76759.rc362297140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76759#discussion_r362298244
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "wf-shell";
> +  version = "0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "WayfireWM";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0xgr5lgrhdab3qm24z0ws1b7xz1mhf6m1gxzgj5wpr4pc7iwc7lw";

For some reason, `fetchSubmodules = true` doesn't seem to work. It fails with:
```
meson.build:22:0: ERROR: Subproject exists but has no meson.build file
```
Running with `--keep-failed` and looking in `/tmp/nix-build-wf-shell-0.3.drv-0/source/subprojects/`, both subdirectories are empty. I wasn't originally aware of `fetchSubmodules`: I looked in nixpkgs for an example to copy, and that's how I ended up doing it the way I did. Not sure if the example I looked at had a good reason to do it by hand or should have been using `fetchSubmodules`.

I was originally wondering whether it would be better to de-vendor the remaining submodule, 'gvc' (The other submodule, gtk-layer-shell is already a separate buildInput, but I suspect it would be ignored if the submodule were also present).

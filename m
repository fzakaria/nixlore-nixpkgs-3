From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.10.1 -> 1.10.2
Date: Thu, 26 Mar 2020 04:25:53 +0000
Message-ID: <83377.rc398310730@nixpkgs.nixlore.dev>
In-Reply-To: <83377.patch.f565c8fd1c23@nixpkgs.nixlore.dev>
References: <83377@nixpkgs.nixlore.dev> <83377.patch.f565c8fd1c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83377#discussion_r398310730
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/cutter.nix b/pkgs/development/tools/analysis/radare2/cutter.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "1.10.2";
>  
>    src = fetchFromGitHub {
>      owner = "radareorg";
>      repo = "cutter";
>      rev = "v${version}";
> -    sha256 = "1gvsrcskcdd1hxrjpkpc657anmfs25f174vxk4wzvn385rnmrxd3";
> +    sha256 = "1icv56gxpzdjqn37pk3g99vgpljdc77i6k0x601iw2885s7s01n6";

Is this the right value?

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bhipple/.cache/nixpkgs-review/pr-83377/build.nix
hash mismatch in fixed-output derivation '/nix/store/5yxp5pmfkd5z5drbvksj6vf9bpz5zzj2-source':
  wanted: sha256:1icv56gxpzdjqn37pk3g99vgpljdc77i6k0x601iw2885s7s01n6
  got:    sha256:0m1854gcb0qb7mw706dasgh1iza57h2kcvfqpdj0l3dxjajjvqrd
[1/0/3 built (1 failed), 49 copied (295.1/295.3 MiB), 61.0 MiB DL]
```

EDIT: Nevermind, I was cleaning up whitespace in the fetcher but clearly introduced a regression a few minutes ago.  I have reverted that PR and this passes `nixpkgs-review` as expected

```
[1 built]
https://github.com/NixOS/nixpkgs/pull/83377
2 package built:
r2-for-cutter radare2-cutter

[0.0 MiB DL]
```

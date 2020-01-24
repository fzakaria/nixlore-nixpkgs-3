From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Merge pull request #78307 from blanky0230/nixos-tuxedo-keyboard
Date: Fri, 24 Jan 2020 23:18:41 +0000
Message-ID: <78307.rc370883284@nixpkgs.nixlore.dev>
In-Reply-To: <78307.patch.f2fea8894dae@nixpkgs.nixlore.dev>
References: <78307@nixpkgs.nixlore.dev> <78307.patch.f2fea8894dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78307#discussion_r370883284
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, kernel, kmod }:
> +
> +stdenv.mkDerivation rec {
> +  name = "tuxedo-keyboard-${kernel.version}-${version}";

```suggestion
  pname = "tuxedo-keyboard-${kernel.version}";
```

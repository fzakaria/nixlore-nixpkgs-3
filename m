From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkvm: init from https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git
Date: Tue, 26 May 2020 22:28:42 +0000
Message-ID: <72699.rc430742309@nixpkgs.nixlore.dev>
In-Reply-To: <72699.r418721368@nixpkgs.nixlore.dev>
References: <72699@nixpkgs.nixlore.dev> <72699.r418721368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72699#discussion_r430742309
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkvm/default.nix b/pkgs/os-specific/linux/lkvm/default.nix
> @@ -0,0 +1,53 @@
> +{ stdenv, fetchgit, libbfd, zlib, libaio, glibc }:
> +
> +stdenv.mkDerivation {
> +  name = "lkvm";
> +  version = "2020-05-19";

The name should denote this is not an official version:

```suggestion
  version = "unstable-2020-05-19";
```

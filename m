From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proot-termux: init at 20190505 (termux fork of proot)
Date: Fri, 09 Aug 2019 21:17:51 +0000
Message-ID: <65831.rc312650973@nixpkgs.nixlore.dev>
In-Reply-To: <65831.patch.28d8df0b572e@nixpkgs.nixlore.dev>
References: <65831@nixpkgs.nixlore.dev> <65831.patch.28d8df0b572e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65831#discussion_r312650973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/proot/termux.nix b/pkgs/tools/system/proot/termux.nix
> @@ -0,0 +1,23 @@
> +{ proot, stdenv, fetchFromGitHub, ... }@args:
> +
> +let
> +  # Enable overriding of proot arguments via proot-termux.override.
> +  # Proot is not a function of `proot`, so this must be filtered out.
> +  vanilla = proot.override
> +    (stdenv.lib.filterAttrs (n: _: n != "proot") args);
> +in vanilla.overrideAttrs (old: {

```suggestion
in proot.overrideAttrs (old: {
```

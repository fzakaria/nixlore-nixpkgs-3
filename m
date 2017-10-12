From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_fwupd:_0.9.6_=E2=86=92_1.0.1?=
Date: Thu, 12 Oct 2017 08:38:02 +0000
Message-ID: <30252.rc144225357@nixpkgs.nixlore.dev>
In-Reply-To: <30252.patch.227a92f69817@nixpkgs.nixlore.dev>
References: <30252@nixpkgs.nixlore.dev> <30252.patch.227a92f69817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30252#discussion_r144225357
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -23,31 +23,61 @@ let version = "0.9.6";
> [...]
> +      postPatch = ''
> +        patchShebangs .
> +      '';
> +
> +      mesonFlags = [
> +        "-Denable-colorhug=false"
> +        "-Denable-man=false"
> +        "-Denable-tests=false"

Any specific reason to disable tests?

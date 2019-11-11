From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Mon, 11 Nov 2019 18:44:15 +0000
Message-ID: <73237.rc344853690@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc344837342@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc344837342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r344853690
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,167 @@ let
> [...]
> -      # FIXME don't duplicate the -enable-kvm etc. flags here yet again!
> -      qemuFlags =
> -        (if system == "x86_64-linux" then "-m 768 " else "-m 512 ") +
> -        (optionalString (system == "x86_64-linux") "-cpu kvm64 ") +
> -        (optionalString (system == "aarch64-linux") "-enable-kvm -machine virt,gic-version=host -cpu host ");
> +      makeMachineConfig = name: pythonDict ({
> +        inherit name;
> +        # FIXME don't duplicate the -enable-kvm etc. flags here yet again!

no i don't know for sure.
`git blame` just yields this: https://github.com/NixOS/nixpkgs/commit/e58624a877342d1fea39b02a5d6528cd53eefefe which doesn't clear it up any further.

i am assuming this refers to qemu-flags being defined here as well:
https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/qemu-flags.nix

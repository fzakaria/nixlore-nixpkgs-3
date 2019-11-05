From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Tue, 05 Nov 2019 23:20:03 +0000
Message-ID: <72860.rc342848080@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r342848080
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fwupd.nix b/nixos/tests/fwupd.nix
> @@ -16,6 +16,6 @@ import ./make-test.nix ({ pkgs, ... }: {
>    };
>  
>    testScript = ''
> -    $machine->succeed("gnome-desktop-testing-runner");
> +    machine.succeed("gnome-desktop-testing-runner")

We should probably standardize on passing the installed test dir to the command instead of setting `XDG_DATA_DIRS`.

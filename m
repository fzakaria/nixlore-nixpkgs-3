From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add developer accessible backdoor to VM tests infrastructure.
Date: Thu, 27 Sep 2018 10:58:53 +0000
Message-ID: <47418.rc220879503@nixpkgs.nixlore.dev>
In-Reply-To: <47418.rc220872338@nixpkgs.nixlore.dev>
References: <47418@nixpkgs.nixlore.dev> <47418.rc220872338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47418#discussion_r220879503
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -55,7 +55,14 @@ with import ../../lib/qemu-flags.nix { inherit pkgs; };
> [...]
> +    virtualisation.qemu.consoles = [ "hvc1" qemuSerialDevice ];
> +
> +    # SSH+socket backdoor, see "Debugging NixOS tests" section in NixOS manual
> +    services.openssh = {
> +      enable = true;
> +      permitRootLogin = "yes";
> +    };
> +    users.extraUsers.root.initialPassword = "backdoor";

There is an empty password already set in this file: https://github.com/NixOS/nixpkgs/blob/922916c51e2d9f664fd80c659bdb21047e0fb464/nixos/modules/testing/test-instrumentation.nix#L136

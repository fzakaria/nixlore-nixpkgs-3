From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add developer accessible backdoor to VM tests infrastructure.
Date: Thu, 27 Sep 2018 10:30:29 +0000
Message-ID: <47418.rc220872338@nixpkgs.nixlore.dev>
In-Reply-To: <47418.patch.e42381caad90@nixpkgs.nixlore.dev>
References: <47418@nixpkgs.nixlore.dev> <47418.patch.e42381caad90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47418#discussion_r220872338
X-GitHub-Login: nlewo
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

Do we really need to set a password?
```
      services.openssh.enable = true;
      services.openssh.permitRootLogin = "yes";
      services.openssh.extraConfig = "PermitEmptyPasswords yes";
      users.extraUsers.root.password = "";
```

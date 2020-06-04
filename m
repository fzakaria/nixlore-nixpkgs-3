From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to use qboot
Date: Thu, 04 Jun 2020 12:20:34 +0000
Message-ID: <88574.rc435209723@nixpkgs.nixlore.dev>
In-Reply-To: <88574.patch.55912f353521@nixpkgs.nixlore.dev>
References: <88574@nixpkgs.nixlore.dev> <88574.patch.55912f353521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88574#discussion_r435209723
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qboot.nix b/nixos/tests/qboot.nix
> @@ -0,0 +1,14 @@
> [...]
> +    virtualisation.bios = pkgs.qboot;
> +  };
> +
> +  testScript =
> +    ''
> +      start_all()
> +      machine.wait_for_unit("multi-user.target")
> +      machine.shutdown()

Do we want to explicitly see that we don't hang on a shutdown, or why aren't we happy waiting for `multi-user.target` only?

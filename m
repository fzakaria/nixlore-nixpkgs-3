From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: init at a10
Date: Mon, 29 Jan 2018 17:35:44 +0000
Message-ID: <34386.rc164505349@nixpkgs.nixlore.dev>
In-Reply-To: <34386.rc164495089@nixpkgs.nixlore.dev>
References: <34386@nixpkgs.nixlore.dev> <34386.rc164495089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34386#discussion_r164505349
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      Looking Glass is an open source application that allows the use of a KVM
> +      (Kernel-based Virtual Machine) configured for VGA PCI Pass-through
> +      without an attached physical monitor, keyboard or mouse. This is the final
> +      step required to move away from dual booting with other operating systems
> +      for legacy programs that require high performance graphics.
> +    '';
> +    homepage = https://looking-glass.hostfission.com/;
> +    license = licenses.gpl2Plus;

The [main.c file](https://github.com/gnif/LookingGlass/blob/06e38d897d2dfb76afc53070a1bf1833f6924649/client/main.c) of the client says "either version 2 of the License, or (at your option) any later version", so I assumed that meant GPL-2.0+.

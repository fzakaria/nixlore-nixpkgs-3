From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 14 Oct 2026 02:02:55 +0000
Message-ID: <570177.rc4266009838@nixpkgs.nixlore.dev>
In-Reply-To: <570177.rc4260501718@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev> <570177.rc4260501718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#discussion_r4266009838
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014020255.Iz-LzxTPh0RnyGobHNPAHkGUsGkwyxPzMQcz5Czl08I@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -19,319 +45,260 @@
> [...]
>  }:
>  
> -assert lib.versionOlder version "391" -> sha256_32bit != null;
>  assert useSettings -> settingsSha256 != null;
>  assert usePersistenced -> persistencedSha256 != null;
>  assert useFabricmanager -> fabricmanagerSha256 != null;
>  assert useFabricmanager -> !useSettings;
> +assert kernel != null -> kernelModuleMakeFlags != [ ];

`mkBranch` passes it on every call, so the default here was dead and it is required now. It stays optional in `default.nix`, where `pkgs.nvidiaPackages` is instantiated with `{ }` and has no kernel to take make flags from.

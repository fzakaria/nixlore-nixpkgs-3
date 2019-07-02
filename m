From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 02 Jul 2019 09:19:10 +0000
Message-ID: <61312.rc299384944@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r299384944
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,358 @@
> [...]
> +  };
> +
> +  options.services.tsmClient = {
> +    enable = lib.options.mkEnableOption ''
> +      IBM Spectrum Protect (Tivoli Storage Manager, TSM)
> +      client system-options file "dsm.sys"
> +      used by TSM command line applications
> +    '';

Intertwining `enable` and `servername` this way is unexpected and confusing. The semantics you described warrant, that you split the module in two (code may stay in the same file). One `programs.tsmClient.enable` that draws in the right wrapped binary, and one `services.tsmClient.enable` which enables the service, forcing that `servername` has to be configured and activating `programs.tsmClient.enable`.

Rationale: The way you constructed this module, the tsm-client binaries are expected to work without configuration. Then you should put them into `programs` instead of `services`. The user's expectation is that, when (s)he does `services.*.enable`, the service gets enabled. This silently fails now, if `servername` is not set. I know, that you correctly documented this behavior. Still, this is unexpected and, thus, confusing.

EDIT: typo

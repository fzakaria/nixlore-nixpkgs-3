From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Sun, 30 Oct 2022 18:38:05 +0000
Message-ID: <88093.rc1008908942@nixpkgs.nixlore.dev>
In-Reply-To: <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r1008908942
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,87 @@
> [...]
> +      description = "SwapSpace Daemon";
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = ''${pkgs.swapspace}/bin/swapspace --swappath="${cfg.path}"''
> +          + optionalString (cfg.cooldown != null)
> +          " --cooldown=${toString cfg.cooldown}"
> +          + optionalString (cfg.minSwapSize != null)
> +          " --min_swapsize=${toString cfg.minSwapSize}"

From the documentation:
> Never bother to allocate any swapfiles smaller than size bytes.  There should be no need to change this variable except for testing.

I suggest removing this argument and the option. For testing, one can just use `extraArgs`.

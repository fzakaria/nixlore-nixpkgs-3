From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Sat, 24 Oct 2026 19:08:30 +0000
Message-ID: <566470.rc4368178258@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.228d2f34c591@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.228d2f34c591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4368178258
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024190830.ioBd9oTt30DFdIrz2jbAEArWAE7XFHC9zZ6L5C-NnpQ@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,86 @@
> [...]
> +  options.services.t3code = {
> +    enable = lib.mkEnableOption "T3 Code, a web GUI for coding agents" // {
> +      description = ''
> +        Whether to enable T3 Code, a web GUI for coding agents.
> +        Do not also run `t3 service install`: it installs a second,
> +        self-updating copy from npm outside the Nix store.
> +      '';
> +    };

Its expected that user shouldnt run anything manually

```suggestion
    enable = lib.mkEnableOption "T3 Code, a web GUI for coding agents";
```

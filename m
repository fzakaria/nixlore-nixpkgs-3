From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] module system: small eval optimization
Date: Tue, 29 Jan 2019 00:12:18 +0000
Message-ID: <54637.rc251646490@nixpkgs.nixlore.dev>
In-Reply-To: <54637.patch.27982b408e46@nixpkgs.nixlore.dev>
References: <54637@nixpkgs.nixlore.dev> <54637.patch.27982b408e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54637#discussion_r251646490
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/service-runner.nix b/nixos/modules/testing/service-runner.nix
> @@ -92,23 +92,25 @@ let
>        exit($mainRes & 127 ? 255 : $mainRes << 8);
>      '';
> 
> +  opts =

I'd suggest changing the formatting to
```nix
opts = { config, name, ... }: {
  options.runner = mkOption {
    internal = true;
    description = ''
      A script that runs the service outside of systemd,
      useful for testing or for using NixOS services outside
      of NixOS.
    '';
  };
  config.runner = makeScript name config;
};
```

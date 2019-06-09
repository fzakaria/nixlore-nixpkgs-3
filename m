From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] os-prober: add test and update
Date: Sun, 09 Jun 2019 19:03:45 +0000
Message-ID: <62904.rc291846601@nixpkgs.nixlore.dev>
In-Reply-To: <62904.patch.4cab05598c73@nixpkgs.nixlore.dev>
References: <62904@nixpkgs.nixlore.dev> <62904.patch.4cab05598c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62904#discussion_r291846601
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -0,0 +1,125 @@
> [...]
> +    {config, pkgs, ...}: ({
> +    imports =
> +          [ ./hardware-configuration.nix
> +            <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
> +          ];
> +    }// (builtins.fromJSON (builtins.readFile ${
> +      pkgs.writeText "simpleConfig.json"
> +      (builtins.toJSON simpleConfig)

Nit: Either put on a single line, or indent the second line

From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 11:35:03 +0000
Message-ID: <82137.rc389605264@nixpkgs.nixlore.dev>
In-Reply-To: <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.patch.bbb1dac0dfeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389605264
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
> @@ -0,0 +1,158 @@
> [...]
> +      serviceConfig.StateDirectory = "gerrit";
> +      serviceConfig.WorkingDirectory = "%S/gerrit";
> +
> +      environment.GERRIT_TMP = "%T";
> +      serviceConfig.PrivateTmp = true;
> +
> +      serviceConfig.ExecStartPre = pkgs.writeScript "gerrit-pre" ''
> +        #! ${pkgs.bash}/bin/bash -eu

```suggestion
      preStart = ''
```

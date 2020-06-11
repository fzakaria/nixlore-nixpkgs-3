From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Thu, 11 Jun 2020 16:42:26 +0000
Message-ID: <88940.rc438924871@nixpkgs.nixlore.dev>
In-Reply-To: <88940.rc438781226@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.rc438781226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r438924871
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/convos.nix b/nixos/modules/services/web-apps/convos.nix
> @@ -0,0 +1,66 @@
> [...]
> +        ExecStart = "${pkgs.convos}/bin/convos daemon";
> +        Restart = "on-failure";
> +        StateDirectory = "convos";
> +        WorkingDirectory = "%S/convos";
> +        DynamicUser = true;
> +        MemoryDenyWriteExecute = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = true;

Ah, yes, you're right :) Looks good to me, assuming all features you want still work as expected ;)

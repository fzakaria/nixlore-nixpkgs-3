From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Thu, 17 Dec 2026 16:12:52 +0000
Message-ID: <523085.rc4965163596@nixpkgs.nixlore.dev>
In-Reply-To: <523085.rc4954288041@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.rc4954288041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4965163596
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/musivault.nix b/nixos/modules/services/web-apps/musivault.nix
> @@ -0,0 +1,192 @@
> [...]
> +
> +      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
> +
> +      serviceConfig = {
> +        ExecStart = lib.getExe cfg.package;
> +        DynamicUser = true;
> +        StateDirectory = "musivault";
> +        WorkingDirectory = "/var/lib/musivault";

No, that's intentional: the service always sees its state at /var/lib/musivault (DynamicUser + StateDirectory), and a custom dataDir is bind-mounted onto /var/lib/private/musivault, the same pattern as services.prowlarr. The package's uploads/logs symlinks point there too. While checking, I found RequiresMountsFor pointed at the mount source rather than the bind mount, so the service survived losing it. Fixed, and the test now covers a custom dataDir.

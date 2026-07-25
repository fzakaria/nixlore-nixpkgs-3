From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/programs/kopia: init
Date: Sat, 25 Jul 2026 15:57:23 +0000
Message-ID: <516018.rc3650466117@nixpkgs.nixlore.dev>
In-Reply-To: <516018.patch.d509e59ab30d@nixpkgs.nixlore.dev>
References: <516018@nixpkgs.nixlore.dev> <516018.patch.d509e59ab30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516018#discussion_r3650466117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725155723.TMGXKPTG79GtUFq3TKYLtGPJTD73dboPosCmRzS_pGs@z>

> diff --git a/nixos/modules/programs/kopia.nix b/nixos/modules/programs/kopia.nix
> @@ -0,0 +1,96 @@
> [...]
> +                _sd_tty=--pipe
> +                [ -t 1 ] && _sd_tty=--pty
> +
> +                # Root has no user manager; use the system manager instead.
> +                _sd_scope=--user
> +                [ "$(${pkgs.coreutils}/bin/id -u)" = "0" ] && _sd_scope=
> +
> +                exec ${pkgs.systemd}/bin/systemd-run $_sd_scope --collect --quiet --same-dir --service-type=exec --wait "$_sd_tty" --unit="kopia-$$" \

```suggestion
                exec ${config.systemd.package}/bin/systemd-run $_sd_scope --collect --quiet --same-dir --service-type=exec --wait "$_sd_tty" --unit="kopia-$$" \
```

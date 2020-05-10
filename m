From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazarr
Date: Sun, 10 May 2020 17:12:15 +0000
Message-ID: <87495.rc422672596@nixpkgs.nixlore.dev>
In-Reply-To: <87495.rc422672520@nixpkgs.nixlore.dev>
References: <87495@nixpkgs.nixlore.dev> <87495.rc422672520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87495#discussion_r422672596
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -0,0 +1,80 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = pkgs.writeShellScript "start-bazarr" ''

Or set `serviceConfig.SyslogIdentifier = "bazarr"`. Not sure what is/should be preferred.

From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Sun, 24 Mar 2019 14:42:22 +0000
Message-ID: <56719.rc268437006@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc268429559@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc268429559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r268437006
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,97 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "postgresql.service" ];
> +      after = [ "network.target" "postgresql.service" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.miniflux}/bin/miniflux";
> +        ExecStartPre = "+${preStart}";
> +        DymanicUser = true;

Unfortunately Nix doesn't raise an error on misspelled sytemd's directives, but systemd was aware of it:
```
$ systemd-analyze verify miniflux.service
/nix/store/05ykqhpahjz6v34759x4ln212ax87b08-unit-miniflux.service/miniflux.service:17: Unknown lvalue 'DymanicUser' in section 'Service'
```

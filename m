From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/darkhttpd: module to enable darkhttpd
Date: Sun, 14 Oct 2018 02:38:53 +0000
Message-ID: <48036.rc224977178@nixpkgs.nixlore.dev>
In-Reply-To: <48036.rc224963997@nixpkgs.nixlore.dev>
References: <48036@nixpkgs.nixlore.dev> <48036.rc224963997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48036#discussion_r224977178
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
> @@ -0,0 +1,77 @@
> [...]
> +    systemd.services.darkhttpd = {
> +      description = "Dark HTTPd";
> +      wants = [ "network.target" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.darkhttpd}/bin/darkhttpd ${optionsToArgs}";

Do you realistically see the darkhttpd package being overridden? Or is it more of a "best practice pattern"?

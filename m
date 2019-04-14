From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tedicross: init at 0.8.7
Date: Sun, 14 Apr 2019 02:35:28 +0000
Message-ID: <58096.rc275138420@nixpkgs.nixlore.dev>
In-Reply-To: <58096.patch.d3423dd5c225@nixpkgs.nixlore.dev>
References: <58096@nixpkgs.nixlore.dev> <58096.patch.d3423dd5c225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58096#discussion_r275138420
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tedicross.nix b/nixos/modules/services/networking/tedicross.nix
> @@ -0,0 +1,142 @@
> [...]
> +        mkdir -p '${cfg.dataDir}'
> +        chmod 750 -R '${cfg.dataDir}'
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.tedicross}/bin/tedicross --config='${configYAML}' --data-dir='${cfg.dataDir}'";
> +        Restart = "always";
> +        User = cfg.user;

Without ever having used this program I can't say for sure, but I get the feeling [DynamicUser](https://www.freedesktop.org/software/systemd/man/systemd.exec.html) would be a better choice here. Unless you have specific reason not to I would entirely remove the `user` and `group` option in favour of DynamicUser.

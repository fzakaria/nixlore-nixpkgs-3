From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Tue, 30 Jul 2019 17:22:55 +0000
Message-ID: <63863.rc308844576@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r308844576
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,181 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        ${generateConfig} | yggdrasil -normaliseconf -useconf > /run/yggdrasil/yggdrasil.conf
> +      '';
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/yggdrasil -useconffile /etc/yggdrasil.conf";

```suggestion
        ExecStart = "${cfg.package}/bin/yggdrasil -useconffile \${RUNTIME_DIRECTORY}/yggdrasil.conf";
```
I think? Though this can just refer to the config path directly unless it needs to be merged by preStart.

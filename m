From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Sun, 09 Aug 2020 10:01:42 +0000
Message-ID: <48740.rc467563142@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc467172276@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc467172276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467563142
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +      systemd.services.mirakurun = {
> +        description = mirakurun.meta.description;
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +        serviceConfig = {
> +          ExecStart = "${mirakurun}/bin/mirakurun";
> +          User = username;
> +          Group = groupname;

I think enabling `DynamicUser` for Mirakurun would complicate things due to the following reasons:

1. In a typical setup, Mirakurun would need access to devices such as tuners and card readers.
2. Mirakurun needs write access to `/etc/mirakurun` for auto-configure

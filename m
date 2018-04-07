From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: init at 2.0.3.3
Date: Sat, 07 Apr 2018 16:19:50 +0000
Message-ID: <38533.rc179920898@nixpkgs.nixlore.dev>
In-Reply-To: <38533.patch.b3aa9ecdf896@nixpkgs.nixlore.dev>
References: <38533@nixpkgs.nixlore.dev> <38533.patch.b3aa9ecdf896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38533#discussion_r179920898
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
> @@ -0,0 +1,38 @@
> [...]
> +    systemd.services.duplicati = {
> +      description = "Duplicati backup";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "duplicati";
> +        Group = "duplicati";
> +        ExecStart = "${pkgs.duplicati}/bin/Duplicati --webservice-interface=any --webservice-port=8200 --server-datafolder=/var/lib/duplicati";

Using these defaults (bind to any interface, listen on 8200 and this data directory) is probably fine for now, the module could be extended to have options for these later on if people need it.

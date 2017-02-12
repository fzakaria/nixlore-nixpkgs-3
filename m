From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Sun, 12 Feb 2017 23:17:02 +0000
Message-ID: <17106.rc100707937@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r100707937
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,119 @@
> [...]
> +    systemd.services = {
> +      openafs-server = {
> +        description = "OpenAFS server";
> +        after = [ "syslog.target" "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        unitConfig = {
> +          ConditionFileNotEmpty = [ "|/etc/openafs/server/rxkad.keytab"
> +                                    "|/etc/openafs/server/KeyFile" ];

I don't know much about openafs. How can I generate these files, when testing your service? Is it reasonable to generate them automatically?

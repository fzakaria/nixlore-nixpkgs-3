From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 17:10:11 +0000
Message-ID: <61312.rc292566844@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291505773@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291505773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292566844
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,301 @@
> [...]
> +    environment.etc."tsm-client/cli.dsm.sys".text = dsmSysText;
> +    services.tsmClient.servers = lib.modules.mkIf (cfgSvc.servername!=null) {
> +      "${cfgSvc.servername}".passwdDir =
> +        lib.modules.mkDefault "/var/lib/tsm-backup/password";
> +    };
> +    systemd.services.tsm-backup = lib.modules.mkIf (cfgSvc.servername!=null) {
> +      description = "IBM Spectrum Protect (Tivoli Storage Manager) Backup";
> +      environment.DSM_CONFIG =

Are you sure that is needed? While I couldn't find an explict statement, my understanding of the documentation is that each option in `dsm.opt` can also be used in `dsm.sys`. A noteable -- but not crucial -- exception are the `servername` and `defaultserver` options, but those options just control which server stanza in `dsm.sys` is to be used.

If my idea of the inner workings of the TSM client is correct, this leaves us with two scenarios, neither of which requires `dsm.opt` to be defined in the NixOS module:

* The system backup is completely controlled by the settings in `dsm.sys`. Any options in a hypothetical `dsm.opt` might as well be stated in `dsm.sys`.
* Users of the command line client want to define additional options that the system administrator didn't add to the system-wide `dsm.sys`. They can do so in their own `dsm.opt` file and provide that one to the client with the `-optfile=/path/to/dsm.opt` command line option, or with the `DSM_CONFIG` environment variable.

@spacefrogg: Can you check if your use cases fit in the scenarios described above and whether they can be handled without `dsm.opt` or with a user-provided `dsm.opt`, respectively? I'm curious if I missed something and there is actually a use case (e.g. an option I overlooked) that must be stated in `dsm.opt` for the system backup service.

Note: Researching on the interplay of `dsm.sys` and `dsm.opt` led me to the `-se` command line option. This option can fully replace the `dsm.opt` file for the backup systemd service, so I removed the file in the recent incarnation of the pull request at hand.

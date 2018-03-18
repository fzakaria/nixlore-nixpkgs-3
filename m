From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 19:09:51 +0000
Message-ID: <36927.rc175300077@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc175295894@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc175295894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175300077
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,567 @@
> [...]
> +    };
> +
> +  mkAuthorizedKey = cfg: appendOnly: key:
> +    let
> +      restrictedArg = "--restrict-to-repository ${escapeShellArg cfg.path}";
> +      appendOnlyArg = optionalString appendOnly "--append-only";
> +      quotaArg = optionalString (cfg.quota != null) "--storage-quota ${cfg.quota}";
> +      command = "borg serve ${restrictedArg} ${appendOnlyArg} ${quotaArg}";

Re: --restrict-to-path. I use that in my local setup (not yet pushed to github). I chose that option because it allowed the client to create the repository it needs. I have something like /data/borgbackup/hosts/machine1 and .../machine2, where each machine may have a number of repositories, managed by the client. I'm currently experimenting with the setup, hence it's not pushed yet. I don't have a good answer. I guess I can flip it around and ask "what's the use case of --restrict-to-repo"?

Ah, it should be "cd ${config.services.borgbackup.repos.${name}.path}". (Or whatever expands to the path where repos are stored, e.g. /var/lib/borgbackup.) Then we can specify repo correctly, I think, without the "." (dot).

Btw, I think it's a good idea to "cd dir && borg serve ...", so that borg isn't run if the cd fails. (Unless that's considered a feature in this setup -- I didn't check.)

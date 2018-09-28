From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Use systemd-tmpfiles to manage /etc symlinks
Date: Fri, 28 Sep 2018 06:52:45 +0000
Message-ID: <47453.rc221156256@nixpkgs.nixlore.dev>
In-Reply-To: <47453.rc221155916@nixpkgs.nixlore.dev>
References: <47453@nixpkgs.nixlore.dev> <47453.rc221155916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47453#discussion_r221156256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -148,13 +143,27 @@ in
> [...]
> +
> +        # remove old files from /etc
> +        source ${./etc-tmpfiles.sh} ${etc-tmpfiles} /etc/.created |
> +          SYSTEMD_LOG_LEVEL=debug ${config.systemd.package}/bin/systemd-tmpfiles --remove -
> +
> +        # finally, create new files in /etc
> +        SYSTEMD_LOG_LEVEL=debug ${config.systemd.package}/bin/systemd-tmpfiles --create ${etc-tmpfiles}
> +        ln -sf ${etc-tmpfiles} /etc/.created

How does it make the process mostly atomic?

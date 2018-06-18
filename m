From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 18:09:36 +0000
Message-ID: <42134.rc196173788@nixpkgs.nixlore.dev>
In-Reply-To: <42134.patch.59e5aabee6b3@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.patch.59e5aabee6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196173788
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journaldriver.nix b/nixos/modules/services/logging/journaldriver.nix
> @@ -0,0 +1,112 @@
> [...]
> +        LOG_NAME                       = cfg.logName;
> +        LOG_STREAM                     = cfg.logStream;
> +        GOOGLE_CLOUD_PROJECT           = cfg.googleCloudProject;
> +        GOOGLE_APPLICATION_CREDENTIALS = cfg.applicationCredentials;
> +
> +        # The directory is set up and permissions are configured by
> +        # systemd via the `StateDirectory` configuration option.
> +        CURSOR_POSITION_FILE = "/var/lib/private/journaldriver/cursor.pos";

Reading `man systemd.exec` on `StateDirectory` tells me that symlinks should be set up to point `/var/lib/journaldriver -> /var/lib/private/journaldriver`, so I think the `private/` infix could be dropped.

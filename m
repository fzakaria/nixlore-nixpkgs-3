From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Thu, 13 Jul 2017 16:43:49 +0000
Message-ID: <27159.rc127269297@nixpkgs.nixlore.dev>
In-Reply-To: <27159.rc127068145@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev> <27159.rc127068145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#discussion_r127269297
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -105,22 +119,22 @@ let
>      GITLAB_UPLOADS_PATH = "${cfg.statePath}/uploads";
>      GITLAB_LOG_PATH = "${cfg.statePath}/log";
>      GITLAB_SHELL_PATH = "${cfg.packages.gitlab-shell}";
> -    GITLAB_SHELL_CONFIG_PATH = "${cfg.statePath}/shell/config.yml";
> +    GITLAB_SHELL_CONFIG_PATH = "${cfg.statePath}/home/config.yml";

I don't see that, in `bin/compile` they move all the binaries to that same directory from `$BUILD_DIR/bin`. It gets its configuration from the [current directory](https://gitlab.com/gitlab-org/gitlab-shell/blob/v5.1.1/go/internal/config/config.go#L30) though, so it seems it assumes it will run from the root of `gitlab-shell` directory.

A much better approach would be to either to patch that code or change their running directories.

If they are going to be moved, it would be best to keep `shell` in their name to make it clear what component of the Gitlab architecture they are part of.

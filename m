From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 16:20:26 +0000
Message-ID: <42134.rc196140200@nixpkgs.nixlore.dev>
In-Reply-To: <42134.patch.59e5aabee6b3@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.patch.59e5aabee6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196140200
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journaldriver.nix b/nixos/modules/services/logging/journaldriver.nix
> @@ -0,0 +1,112 @@
> [...]
> +      };
> +
> +      environment = {
> +        "RUST_LOG"                       = cfg.logLevel;
> +        "LOG_NAME"                       = cfg.logName;
> +        "LOG_STREAM"                     = cfg.logStream;
> +        "GOOGLE_CLOUD_PROJECT"           = cfg.googleCloudProject;
> +        "GOOGLE_APPLICATION_CREDENTIALS" = cfg.applicationCredentials;

I think it would be nicer to not use the `"` here, `RUST_LOG = cfg.logLevel` works just fine.

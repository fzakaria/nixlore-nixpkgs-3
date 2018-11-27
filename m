From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 27 Nov 2018 18:02:25 +0000
Message-ID: <44086.rc236780823@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc236718724@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc236718724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r236780823
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -0,0 +1,181 @@
> [...]
> +      default = pkgs.paperless;
> +      defaultText = "pkgs.paperless";
> +      description = "The Paperless package to use.";
> +    };
> +
> +    manage = mkOption {
> +      type = types.package;
> +      readOnly = true;

To aid discoverability and to ease scripting: The manage script is also symlinked to dataDir, but it's only available when the service has been run at least once – which might be confusing. But I'm fine with removing it if you'd recommend it.
By the way: `autoSetupDB` may also be a fine candidate for removal, as there are few good reasons to disable it.

Thanks a lot for having another look at this PR, I really appreciate your attention to the details!

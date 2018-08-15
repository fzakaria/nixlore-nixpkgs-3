From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 11:34:49 +0000
Message-ID: <45055.rc210241372@nixpkgs.nixlore.dev>
In-Reply-To: <45055.rc210234863@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.rc210234863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210241372
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
> @@ -0,0 +1,27 @@
> +# slack-cli must be configured using the SLACK_CLI_TOKEN environment
> +# variable. Using `slack init` will not work because it tries to write
> +# to the Nix store.

Sounds like that should be in the home directory. Where does it regularly save it?

But either way, your call. I don't use the application. Just silently failing without giving the user a hint for the reason is sub-optimal.

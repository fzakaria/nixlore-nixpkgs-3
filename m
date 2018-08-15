From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 11:25:40 +0000
Message-ID: <45055.rc210239745@nixpkgs.nixlore.dev>
In-Reply-To: <45055.rc210234863@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.rc210234863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210239745
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
> @@ -0,0 +1,27 @@
> +# slack-cli must be configured using the SLACK_CLI_TOKEN environment
> +# variable. Using `slack init` will not work because it tries to write
> +# to the Nix store.

It could be worked around by changing the location it saves to, but then a decision would have to be made where that should be. A wrapper script that warns if the environment variable is not set is a good idea though.

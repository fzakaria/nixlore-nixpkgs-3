From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 15:19:19 +0000
Message-ID: <45055.rc210304667@nixpkgs.nixlore.dev>
In-Reply-To: <45055.rc210296862@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.rc210296862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210304667
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    variable. Using `slack init` will not work because it tries to write to the
> +    Nix store.
> +
> +    MESSAGE
> +
> +    export PATH=${lib.makeBinPath [ curl jq ]}:"$PATH"
> +    exec "$(dirname "$0")/.slack-wrapped" "$@"
> +  '';

I guess what would work, and what a lot of packages do, is to use `cat <<-EOF` to write the script to `$out/bin/foo` in `installPhase`, such that you have access to the `$out` variable.

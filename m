From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onefetch: init at 1.7.0
Date: Tue, 29 Oct 2019 22:54:26 +0000
Message-ID: <72254.rc340363781@nixpkgs.nixlore.dev>
In-Reply-To: <72254.patch.2a9b328cf9da@nixpkgs.nixlore.dev>
References: <72254@nixpkgs.nixlore.dev> <72254.patch.2a9b328cf9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72254#discussion_r340363781
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/onefetch/default.nix b/pkgs/tools/misc/onefetch/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    };
> +    cargoSha256 = "0cpfjxn6nqsrnmgvjzr17n6xbbyfl9c91d5kbrmxb6jyig98k6aq";
> +    buildInputs = [ ];
> +    CARGO_HOME = "$(mktemp -d cargo-home.XXX)";
> +
> +    meta = with lib; {
> +      homepage = https://github.com/o2sh/onefetch;
> +      description = ''Displays information about your Git project directly on your terminal'';

Please don't use ``''`` if no multi line.

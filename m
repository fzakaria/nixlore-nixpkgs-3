From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tedicross: init at 0.8.7
Date: Sun, 14 Apr 2019 11:37:18 +0000
Message-ID: <58096.rc275152505@nixpkgs.nixlore.dev>
In-Reply-To: <58096.rc275138515@nixpkgs.nixlore.dev>
References: <58096@nixpkgs.nixlore.dev> <58096.rc275138515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58096#discussion_r275152505
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tedicross.nix b/nixos/modules/services/networking/tedicross.nix
> @@ -0,0 +1,142 @@
> [...]
> +  configYAML = pkgs.runCommand "tedicross-settings.yaml" { preferLocalBuild = true; } ''
> +    ${pkgs.remarshal}/bin/json2yaml -i ${configJSON} -o $out
> +  '';
> +
> +in {
> +  options = {
> +    services.tedicross = {
> +      enable = mkOption {

@pacien I made a mistake, I'm sorry!
https://github.com/NixOS/nixpkgs/blob/2e9e63195bf7e371112e95b743c1263759db6e8b/lib/options.nix#L68
So what I should have suggested is: `enable = mkEnableOption "the TediCross Telegram-Discord bridge service.";` as the "Whether to enable " bit is already there.

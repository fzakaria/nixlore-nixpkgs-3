From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 10 Mar 2020 20:52:52 +0000
Message-ID: <80931.rc390603821@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.629d3bab18f1@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.629d3bab18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r390603821
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,62 @@
> [...]
> +    bindPort = mkOption {
> +      type = types.int;
> +      default = 53;
> +      description = "DNS listening port number.";
> +    };
> +
> +    extraConfig = mkOption {
> +      type = types.lines;

Please use the approach described in NixOS/rfcs#42 instead, since it provides multiple benefits for the future. That is:
- Replace this option with a `settings` option that has a type of
  ```nix
  attrsOf (oneOf [ str int bool ])
  ```
  instead, representing the config as a Nix value, not a string.
- In the `config` section of the module, specify the default values by setting e.g.
  ```nix
  {
    services.smartdns.settings.bind = mkDefault ":${toString cfg.bindPort}";
  }
  ```
- Generate the config file with a generator function from the `settings` option, like this:
  ```nix
  let
    confFile = pkgs.writeText "smartdns.conf" (
      with generators; toKeyValue {
        mkKeyValue = mkKeyValueDefault {
          mkValueString = v:
            if isBool v then if v then "yes" else "no"
            else mkValueStringDefault {} v;
        } " ";
      } cfg.settings);
  in /* ... */
  ```

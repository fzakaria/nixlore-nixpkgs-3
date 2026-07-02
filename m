From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Thu, 02 Jul 2026 16:24:18 +0000
Message-ID: <537239.rc3514604123@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3514604123
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260702162418.1DxP0MQUIls6A0CfHwEH8dozGTgrir8k4juPs4iuBNY@z>

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,70 @@
> [...]
> +    environment.etc."jj/config.toml" = mkIf (cfg.settings != { }) {
> +      source = format.generate "jujutsu-config.toml" cfg.settings;
> +    };
> +
> +    assertions = [
> +      {
> +        assertion = versionAtLeast "0.43.0" cfg.package.version;
> +        message = "jujutsu support for system-wide configuration was added in 0.43.0";

This message would look a bit vague to a user that supplies a package that's incompatible as the assertion that has been run (`versionAtLeast "0.43.0" cfg.package.version`) doesn't show up in `nix`'s output. It should probably say something like ```"`${options.programs.jujutsu.package}` is too old. The version supplied is ${cfg.package.version}, and support for system-wide configuration was added in 0.43.0"```

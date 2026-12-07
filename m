From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Mon, 07 Dec 2026 13:38:49 +0000
Message-ID: <537239.rc4826128545@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r4826128545
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207133849.lMEQb0KJWeQSXfgG1Xxzfk_icrAi7s04jQDuPzBX1-8@z>

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    package = mkPackageOption pkgs "jujutsu" { };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = versionAtLeast "0.43.0" cfg.package.version;

This is the wrong way around, I just tested this and got:
> ```
> Failed assertions:
> - jujutsu is too old. The version supplied is 0.47.1, and support for system-wide configuration was added in 0.43.0
> ```

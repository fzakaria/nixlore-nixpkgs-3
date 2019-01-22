From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor pam-u2f: add keysPath, verbose, fix docs about u2f_keys path
Date: Tue, 22 Jan 2019 17:32:07 +0000
Message-ID: <11886.rc249884939@nixpkgs.nixlore.dev>
In-Reply-To: <11886.patch.b5fbc0528d0d@nixpkgs.nixlore.dev>
References: <11886@nixpkgs.nixlore.dev> <11886.patch.b5fbc0528d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11886#discussion_r249884939
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -450,11 +449,86 @@ in
> [...]
> +          This file can be generated using <command>pamu2fcfg</command> command.
> +
> +          More about that you can read on
> +          <literal>https://developers.yubico.com/pam-u2f/</literal>.
> +        '';
> +      };
> +      control = mkOption {
> +        default = "required";

It's currently set to `sufficient`, setting it to `required` might unexpectedly change the behavior for everyone. Please set this back to `sufficient`

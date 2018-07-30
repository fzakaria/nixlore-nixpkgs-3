From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add new module for cfssl
Date: Mon, 30 Jul 2018 20:11:56 +0000
Message-ID: <44127.rc206304978@nixpkgs.nixlore.dev>
In-Reply-To: <44127.rc206281363@nixpkgs.nixlore.dev>
References: <44127@nixpkgs.nixlore.dev> <44127.rc206281363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44127#discussion_r206304978
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
> @@ -0,0 +1,209 @@
> [...]
> +            (opt "ca" ca)
> +            (opt "ca-key" caKey)
> +            (opt "ca-bundle" caBundle)
> +            (opt "int-bundle" intBundle)
> +            (opt "int-dir" intDir)
> +            (opt "metadata" metadata)
> +            (opt "remote" remote)
> +            (opt "config" configFile)

@Infinisil I hear what you say. But the config file does not have the same options as the cmdline options. Ref: https://github.com/cloudflare/cfssl/blob/80d5f5b4cfe73f5a918b851f03d468eb28499131/config/config.go#L74

Unfortunately it's not well documented, but the config file contains an optional list of different profiles for CA-signing. While some flags overlap - like AuthConfig (remotes) and CN-constraints - others do not. Like Bind Address (only cmdline) and Cert content (expirty, constraints etc.) (only configfile).

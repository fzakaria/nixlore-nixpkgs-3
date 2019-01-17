From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improving integration of `nslcd`, PAM and `openldap`.
Date: Thu, 17 Jan 2019 13:29:29 +0000
Message-ID: <53762.rc248669772@nixpkgs.nixlore.dev>
In-Reply-To: <53762.patch.65cfba23af3c@nixpkgs.nixlore.dev>
References: <53762@nixpkgs.nixlore.dev> <53762.patch.65cfba23af3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53762#discussion_r248669772
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -232,21 +256,31 @@ in
> [...]
> +          umask 0077
> +          conf="$(mktemp)"
> +          {
> +            cat ${nslcdConfig.source}
> +            test -z "${cfg.bind.distinguishedName}" -o ! -f "${cfg.bind.password}" ||
> +            printf 'bindpw %s\n' "$(cat ${cfg.bind.password})"
> +            test -z "${cfg.daemon.rootpwmoddn}" -o ! -f "${cfg.daemon.rootpwmodpw}" ||
> +            printf 'rootpwmodpw %s\n' "$(cat ${cfg.daemon.rootpwmodpw})"

Does this need any escaping?

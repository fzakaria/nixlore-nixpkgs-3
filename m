From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improving integration of `nslcd`, PAM and `openldap`.
Date: Fri, 18 Jan 2019 04:19:18 +0000
Message-ID: <53762.rc248924090@nixpkgs.nixlore.dev>
In-Reply-To: <53762.rc248669772@nixpkgs.nixlore.dev>
References: <53762@nixpkgs.nixlore.dev> <53762.rc248669772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53762#discussion_r248924090
X-GitHub-Login: ju1m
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

I've pushed a change quoting `${cfg.bind.password}` and `${cfg.daemon.rootpwmodpw}` in the `cat` since here someone could be using (very unwise) paths with spaces. What kind of escaping do you have in mind?

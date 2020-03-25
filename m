From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] samba: build with profiling enabled
Date: Wed, 25 Mar 2020 14:34:36 +0000
Message-ID: <82509.rc397902691@nixpkgs.nixlore.dev>
In-Reply-To: <82509.patch.4b2da39fffe5@nixpkgs.nixlore.dev>
References: <82509@nixpkgs.nixlore.dev> <82509.patch.4b2da39fffe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82509#discussion_r397902691
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -66,16 +106,20 @@ stdenv.mkDerivation rec {
> [...]
>      "--disable-rpath"
>    ] ++ singleton (if enableDomainController
>           then "--with-experimental-mit-ad-dc"
>           else "--without-ad-dc")
> -    ++ optionals (!enableLDAP) [ "--without-ldap" "--without-ads" ]
> +    ++ optionals enableKerberos [
> +    "--with-system-mitkrb5"
> +    "--with-system-mitkdc ${krb5Full}"

Currently this works as `configureFlags` are split by bash but when we switch to proper argument arrays with `structuredAttrs`, it will break.

You shoould use

```suggestion
    "--with-system-mitkdc" "${krb5Full}"
```

or better

```suggestion
    "--with-system-mitkdc=${krb5Full}"
```

if the `configure` script supports it.

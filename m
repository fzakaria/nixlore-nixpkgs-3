From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinyproxy: fix config generation handling of strings
Date: Sat, 11 Oct 2025 20:48:04 +0000
Message-ID: <411151.rc2423126942@nixpkgs.nixlore.dev>
In-Reply-To: <411151.patch.51e905a84e99@nixpkgs.nixlore.dev>
References: <411151@nixpkgs.nixlore.dev> <411151.patch.51e905a84e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411151#discussion_r2423126942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251011204804.zOTaiPQr2tKK9vilF5Cg16WEfWomPjbvGMwGVR8nfTU@z>

> diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
> @@ -86,8 +81,9 @@ in
>                Filter = mkOption {
>                  type = types.nullOr types.path;
>                  default = null;
> +                apply = val: if val != null then "\"${val}\"" else val;
>                  description = ''
> -                  Tinyproxy supports filtering of web sites based on URLs or domains. This option specifies the location of the file containing the filter rules, one rule per line.
> +                  Tinyproxy supports filtering of web sites based on URLs or domains. This option specifies the location of the file containing the filter rules, one rule per line. The filename will be quoted.

```suggestion
                  Tinyproxy supports filtering of web sites based on URLs or domains.
                  This option specifies the location of the file containing the filter rules, one rule per line.
                  The filename will be quoted.
```

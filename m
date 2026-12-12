From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamspeak6-client: 6.0.0-beta5.2 -> 6.0.0-beta5.3, fetch from Internet Archive
Date: Sat, 12 Dec 2026 21:43:10 +0000
Message-ID: <601375.rc4900782782@nixpkgs.nixlore.dev>
In-Reply-To: <601375.patch.34fbab648de2@nixpkgs.nixlore.dev>
References: <601375@nixpkgs.nixlore.dev> <601375.patch.34fbab648de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601375#discussion_r4900782782
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212214310.2yI3tkEfJV2ZWws1-v957c6cmYAqFQ3vCby0riAi7VQ@z>

> diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
> @@ -36,11 +36,12 @@
> [...]
> -  version = "6.0.0-beta5.2";
> +  version = "6.0.0-beta5.3";
>  
>    src = fetchurl {
> -    url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
> -    hash = "sha256-QsxGxjH8K6poZ2L9yeixWX93RvpKSwR14bgzLIxX3S8=";
> +    # Upstream deletes old versions from their download server very quickly.
> +    url = "https://web.archive.org/web/20261212135413/https://files.teamspeak-services.com/pre_releases/client/6.0.0-beta5.3/teamspeak-client.tar.xz";

```suggestion
    url = "https://web.archive.org/web/20261212135413/https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
```

Nitpick, LGTM otherwise.

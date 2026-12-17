From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamspeak6-client: 6.0.0-beta5.2 -> 6.0.0-beta5.3, fetch from Internet Archive
Date: Thu, 17 Dec 2026 23:41:32 +0000
Message-ID: <601375.rc4970818442@nixpkgs.nixlore.dev>
In-Reply-To: <601375.patch.14cf7356a778@nixpkgs.nixlore.dev>
References: <601375@nixpkgs.nixlore.dev> <601375.patch.14cf7356a778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601375#discussion_r4970818442
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217234132.xsDrh91nxxPl2fF91TEl2OEO5EYf1NnELoUJ1uJju88@z>

> diff --git a/pkgs/by-name/te/teamspeak6-client/update.sh b/pkgs/by-name/te/teamspeak6-client/update.sh
> @@ -1,13 +1,17 @@
> [...]
> -#!nix-shell --pure -i bash -p bash curl cacert ripgrep nix nix-update git
> +#!nix-shell --pure -i bash -p bash curl cacert common-updater-scripts gnugrep nix nix-update jq
>  set -euo pipefail
>  
> +download_url=$(
> +    curl --fail --silent --show-error "https://teamspeak.com/en/downloads/#ts6client" |
> +    grep -o 'https://files.teamspeak-services.com/pre_releases/client/.*/teamspeak-client.tar.xz' |
> +    head -n1

Nit: at a glance these look like separate statements due to (lack of) indentation.

```suggestion
    curl --fail --silent --show-error "https://teamspeak.com/en/downloads/#ts6client" |
        grep -o 'https://files.teamspeak-services.com/pre_releases/client/.*/teamspeak-client.tar.xz' |
        head -n1
```

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamspeak6-client: 6.0.0-beta5.2 -> 6.0.0-beta5.3, fetch from Internet Archive
Date: Fri, 18 Dec 2026 00:08:00 +0000
Message-ID: <601375.rc4971042371@nixpkgs.nixlore.dev>
In-Reply-To: <601375.patch.14cf7356a778@nixpkgs.nixlore.dev>
References: <601375@nixpkgs.nixlore.dev> <601375.patch.14cf7356a778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601375#discussion_r4971042371
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218000800.0klLMPSvLc6cEgLuKtgkGMhXvrxc8CppxecF-YQZY4M@z>

> diff --git a/pkgs/by-name/te/teamspeak6-client/update.sh b/pkgs/by-name/te/teamspeak6-client/update.sh
> @@ -18,4 +22,54 @@ if [[ "$latest_version" == "$current_version" ]]; then
>      exit 0
>  fi
>  
> -nix-update teamspeak6-client --version "$latest_version"
> +get_latest_snapshot_url() {
> +    local resp=$(curl -L --fail --silent --show-error \
> +        "https://archive.org/wayback/available?url=$1")

shellcheck SC2155: Declare and assign separately to avoid masking return values.
```suggestion
    local resp
    resp=$(curl -L --fail --silent --show-error \
        "https://archive.org/wayback/available?url=$1")
```

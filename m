From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-lumo-code: init at 0.6.9
Date: Wed, 16 Dec 2026 14:59:18 +0000
Message-ID: <600453.rc4947952486@nixpkgs.nixlore.dev>
In-Reply-To: <600453.patch.53b1a8c783cc@nixpkgs.nixlore.dev>
References: <600453@nixpkgs.nixlore.dev> <600453.patch.53b1a8c783cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600453#discussion_r4947952486
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216145918.qxfaV4ArKOvtwtwNhztygoxldHCblWObEWtIa2GYN30@z>

> diff --git a/pkgs/by-name/pr/proton-lumo-code/update.sh b/pkgs/by-name/pr/proton-lumo-code/update.sh
> @@ -0,0 +1,64 @@
> [...]
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."
> +
> +tmp=$(mktemp -d)
> +trap 'rm -rf "$tmp"' EXIT
> +
> +fetch() {
> +  curl --fail --silent --show-error --location "$releases/$1"

```suggestion
  curl --fail --silent --show-error --location --retry 3 --connect-timeout 10 --max-time 120 "$releases/$1"
```

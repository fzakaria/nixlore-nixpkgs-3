From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Thu, 03 Dec 2026 20:07:36 +0000
Message-ID: <597185.rc4790757864@nixpkgs.nixlore.dev>
In-Reply-To: <597185.patch.8f8fccddd346@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.patch.8f8fccddd346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4790757864
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203200736.pzB-bJqy03cdy2uwaGJJICqZed4hmhIQ0mUU-X5Okn0@z>

> diff --git a/pkgs/by-name/re/rex-terminal/package.nix b/pkgs/by-name/re/rex-terminal/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      cd "$(git rev-parse --show-toplevel)"
> +      url=$(curl -fsSL --proto '=https' '${releaseBase}/appcast.xml' |
> +        xmlstarlet sel -t -v '/rss/channel/item[1]/enclosure/@url')
> +      if [[ ! "$url" =~ ^"${releaseBase}/Rex-"([0-9]+\.[0-9]+\.[0-9]+)-([0-9]+)\.dmg$ ]]; then
> +        printf 'Unexpected Rex DMG URL: %s\n' "$url" >&2
> +        exit 1
> +      fi
> +      update-source-version pkgsCross.aarch64-darwin.rex-terminal "''${BASH_REMATCH[1]}.''${BASH_REMATCH[2]}"

if you pass `--system=aarch64-darwin` you should be able to get rid of `pkgsCross`

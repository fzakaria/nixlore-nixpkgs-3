From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-ide: init at 1.4.326
Date: Wed, 11 Nov 2026 04:01:13 +0000
Message-ID: <585502.rc4533852890@nixpkgs.nixlore.dev>
In-Reply-To: <585502.patch.c7950c3b3a72@nixpkgs.nixlore.dev>
References: <585502@nixpkgs.nixlore.dev> <585502.patch.c7950c3b3a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585502#discussion_r4533852890
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111040113.m3Mw_DZaPWedH1XrPT5aE7YpzRe56CUrMiN-TmUbaws@z>

> diff --git a/pkgs/by-name/or/orca-ide/update.sh b/pkgs/by-name/or/orca-ide/update.sh
> @@ -0,0 +1,26 @@
> [...]
> +  echo "orca-ide is up to date: $currentVersion"
> +  exit 0
> +fi
> +
> +electronMajor=$(curl -fsSL "https://raw.githubusercontent.com/stablyai/orca/v$latestVersion/package.json" | jq --raw-output '.devDependencies.electron | capture("(?<major>[0-9]+)").major')
> +currentElectron=$(nix-instantiate --eval --raw -A orca-ide.electron.version)
> +if [[ "$electronMajor" != "${currentElectron%%.*}" ]]; then
> +  echo "orca-ide $latestVersion needs Electron $electronMajor: switch package.nix to electron_$electronMajor" >&2

Cant you just use `sed` or some similar tool to replace the version directly here?

From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Sat, 14 Sep 2019 11:48:15 +0000
Message-ID: <67942.rc324422138@nixpkgs.nixlore.dev>
In-Reply-To: <67942.rc324366474@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev> <67942.rc324366474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r324422138
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-systemd-user-units.sh b/pkgs/build-support/setup-hooks/move-systemd-user-units.sh
> @@ -0,0 +1,24 @@
> [...]
> +fixupOutputHooks+=(_moveSystemdUserUnits)
> +
> +_moveSystemdUserUnits() {
> +    if [ "${dontMoveSystemdUserUnits:-0}" = 1 ]; then return; fi
> +    if [ ! -e "${prefix:?}/lib/systemd/user" ]; then return; fi
> +    local source="$prefix/lib/systemd/user"
> +    local target="$prefix/share/systemd/user"
> +    echo "moving $source/* to $target"

The intent is to print `*`, not expand to file names. Like the `move-sbin.sh` hook.

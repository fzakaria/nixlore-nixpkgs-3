From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Fri, 13 Sep 2019 20:59:26 +0000
Message-ID: <67942.rc324366474@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r324366474
X-GitHub-Login: worldofpeace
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

Is the glob here supposed to catch?
If so the `*` needs to be unquoted.

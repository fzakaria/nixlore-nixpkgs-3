From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd-mpris: init at 0.2.3
Date: Sun, 28 Jul 2019 05:30:23 +0000
Message-ID: <65340.rc307985979@nixpkgs.nixlore.dev>
In-Reply-To: <65340.rc307976039@nixpkgs.nixlore.dev>
References: <65340@nixpkgs.nixlore.dev> <65340.rc307976039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65340#discussion_r307985979
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpd-mpris/default.nix b/pkgs/tools/audio/mpd-mpris/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  subPackages = [ "cmd/${pname}" ];
> +
> +  postInstall = ''
> +    substituteInPlace mpd-mpris.service \
> +      --replace /usr/bin $out/bin
> +    mkdir -p $out/lib/systemd/user
> +    cp mpd-mpris.service $out/lib/systemd/user

TIL after reading [this](https://unix.stackexchange.com/questions/224992/where-do-i-put-my-systemd-unit-file) that if I `ln -s ~/.nix-profile/lib/systemd ~/.local/share/systemd`, `systemctl enable` works.. However, trying out the following:

```
export SYSTEMD_UNIT_PATH="$HOME/.nix-profile/lib/systemd/user:"
systemctl --user enable mpd-mpris
```

Without the symlink, didn't work..

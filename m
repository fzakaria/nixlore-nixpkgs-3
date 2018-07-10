From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triggerhappy: init at 0.5.0
Date: Tue, 10 Jul 2018 08:53:48 +0000
Message-ID: <43238.rc201264519@nixpkgs.nixlore.dev>
In-Reply-To: <43238.patch.00562b5a9a7f@nixpkgs.nixlore.dev>
References: <43238@nixpkgs.nixlore.dev> <43238.patch.00562b5a9a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43238#discussion_r201264519
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/triggerhappy/default.nix b/pkgs/tools/inputmethods/triggerhappy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace Makefile --replace "/usr/" "/"
> +    substituteInPlace Makefile --replace "/sbin/" "/bin/"
> +  '';
> +
> +  postInstall = ''
> +    install -D -m 644 -t "$out/etc/triggerhappy/triggers.d" "triggerhappy.conf.examples"
> +    install -D -m 644 -t "$out/usr/lib/systemd/system" "systemd/triggerhappy.service" "systemd/triggerhappy.socket"
> +    install -D -m 644 -T "udev/triggerhappy-udev.rules" "$out/usr/lib/udev/rules.d/97-triggerhappy.rules"

Nitpick: It would be nice to use '-t' consistently. Otherwise it can quickly get confusion which file is copied to which directory.

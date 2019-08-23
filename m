From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dbus: don't make datadir /etc, set runstatedir to /run
Date: Fri, 23 Aug 2019 23:36:47 +0000
Message-ID: <67363.rc317331135@nixpkgs.nixlore.dev>
In-Reply-To: <67363.patch.9ff1601dc734@nixpkgs.nixlore.dev>
References: <67363@nixpkgs.nixlore.dev> <67363.patch.9ff1601dc734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67363#discussion_r317331135
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -1,92 +1,110 @@
> [...]
> +
> +  installFlags = [
> +    "sysconfdir=${placeholder ''out''}/etc"
> +    "datadir=${placeholder ''out''}/share"
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/xml/dbus"

Should not we change `make-dbus-conf.nix` to use the existing path `$out/share/xml/dbus-1`

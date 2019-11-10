From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.4
Date: Sun, 10 Nov 2019 09:30:19 +0000
Message-ID: <73149.rc344481425@nixpkgs.nixlore.dev>
In-Reply-To: <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
References: <73149@nixpkgs.nixlore.dev> <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73149#discussion_r344481425
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    -i $out/sbin/ras-mc-ctl
> +    # create database and label dirs on startup
> +    wrapProgram $out/sbin/rasdaemon \
> +      --run "${coreutils}/bin/mkdir -p /var/lib/rasdaemon"
> +    wrapProgram $out/sbin/ras-mc-ctl \
> +      --run "${coreutils}/bin/mkdir -p /etc/ras/dimm_labels.d"
> +    # patch in LOCALE_ARCHIVE into systemd service
> +    s='Environment="LOCALE_ARCHIVE=${glibcLocales}\/lib\/locale\/locale-archive"'

Use `|` instead of `/` for the sed delimiter. Then you don't need so much escaping :)

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: reload user units
Date: Mon, 13 Aug 2018 21:02:36 +0000
Message-ID: <44990.rc209757774@nixpkgs.nixlore.dev>
In-Reply-To: <44990.rc209751403@nixpkgs.nixlore.dev>
References: <44990@nixpkgs.nixlore.dev> <44990.rc209751403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44990#discussion_r209757774
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -412,6 +412,21 @@ sub filterUnits {
> [...]
> +    if ($f =~ "\\.") {
> +        next;
> +    }
> +
> +    my $name = getpwuid(int($f));
> +    print STDERR "reloading user units for $name...\n";
> +
> +    system("su -l $name -c \$'XDG_RUNTIME_DIR=/run/user/$f @systemd@/bin/systemctl --user daemon-reload'");

thx, totally missed that!

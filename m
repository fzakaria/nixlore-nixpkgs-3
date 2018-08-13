From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: reload user units
Date: Mon, 13 Aug 2018 20:40:45 +0000
Message-ID: <44990.rc209751403@nixpkgs.nixlore.dev>
In-Reply-To: <44990.patch.fc2bde6d7a36@nixpkgs.nixlore.dev>
References: <44990@nixpkgs.nixlore.dev> <44990.patch.fc2bde6d7a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44990#discussion_r209751403
X-GitHub-Login: edolstra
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

Running programs under arbitrary user accounts from a root script frightens me. In any case, it should be 
```
system("su", "-l", $name, "-c" "command...");
```
to prevent shell interpolation etc.

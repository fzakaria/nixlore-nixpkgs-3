From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: reload user units
Date: Tue, 14 Aug 2018 11:30:27 +0000
Message-ID: <44990.rc209916663@nixpkgs.nixlore.dev>
In-Reply-To: <44990.rc209914021@nixpkgs.nixlore.dev>
References: <44990@nixpkgs.nixlore.dev> <44990.rc209914021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44990#discussion_r209916663
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -412,6 +412,19 @@ sub filterUnits {
> [...]
> +open my $listActiveUsers, '-|', '@systemd@/bin/loginctl list-users --no-legend';
> +while (my $f = <$listActiveUsers>) {
> +    $f =~ s/^\s+//;
> +    $f =~ s/\s+\n$//;
> +    my ($uid, $name) = split / /, $f, 2;
> +    print STDERR "reloading user units for $name...\n";
> +
> +    system("su", "-l", $name, "-c", "XDG_RUNTIME_DIR=/run/user/$uid @systemd@/bin/systemctl --user daemon-reload");

no, it simply reloads the configuration files in `/etc/systemd/user`, you have to restart them manually ATM. Some lines above the same will be done for system-wide services.

The patch simply reloads the services, but doesn't restart them. I started working on this locally, but this task is way harder and will take some time before I can file a usable patch. However I thought that this change might be worth to publish for now :)

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: reload user units
Date: Tue, 14 Aug 2018 11:18:47 +0000
Message-ID: <44990.rc209914021@nixpkgs.nixlore.dev>
In-Reply-To: <44990.patch.fc2bde6d7a36@nixpkgs.nixlore.dev>
References: <44990@nixpkgs.nixlore.dev> <44990.patch.fc2bde6d7a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44990#discussion_r209914021
X-GitHub-Login: Mic92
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

Can daemon-reload start services? If so it might be better of after `systemd-tmpfiles`.

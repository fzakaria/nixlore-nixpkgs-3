From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: reload user units
Date: Tue, 14 Aug 2018 10:51:34 +0000
Message-ID: <44990.rc209908085@nixpkgs.nixlore.dev>
In-Reply-To: <44990.patch.fc2bde6d7a36@nixpkgs.nixlore.dev>
References: <44990@nixpkgs.nixlore.dev> <44990.patch.fc2bde6d7a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44990#discussion_r209908085
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -412,6 +412,19 @@ sub filterUnits {
>  # Make systemd reload its units.
>  system("@systemd@/bin/systemctl", "daemon-reload") == 0 or $res = 3;
>  
> +# Reload user units
> +open my $listActiveUsers, '-|', '@systemd@/bin/loginctl list-users --no-legend';

It does not make a difference here, but for consistency splitting arguments is better.

```
open my $listActiveUsers, '-|', '@systemd@/bin/loginctl', 'list-users', '--no-legend';
```

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 13:58:46 +0000
Message-ID: <84608.rc404830746@nixpkgs.nixlore.dev>
In-Reply-To: <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev> <84608.patch.09a99d2f0c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#discussion_r404830746
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -7,6 +7,7 @@
>  use Net::DBus;
>  use Sys::Syslog qw(:standard :macros);
>  use Cwd 'abs_path';
> +use experimental 'smartmatch';

Not sure if that's a good idea.

From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: reload user units
Date: Mon, 13 Aug 2018 20:41:47 +0000
Message-ID: <44990.rc209751696@nixpkgs.nixlore.dev>
In-Reply-To: <44990.patch.fc2bde6d7a36@nixpkgs.nixlore.dev>
References: <44990@nixpkgs.nixlore.dev> <44990.patch.fc2bde6d7a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44990#discussion_r209751696
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -412,6 +412,21 @@ sub filterUnits {
>  # Make systemd reload its units.
>  system("@systemd@/bin/systemctl", "daemon-reload") == 0 or $res = 3;
>  
> +# Reload user units
> +opendir (DIR, "/run/user") or $res = 3;

Shouldn't this use `loginctl` to get active sessions?

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: reload user units
Date: Mon, 13 Aug 2018 21:04:21 +0000
Message-ID: <44990.rc209758253@nixpkgs.nixlore.dev>
In-Reply-To: <44990.rc209751696@nixpkgs.nixlore.dev>
References: <44990@nixpkgs.nixlore.dev> <44990.rc209751696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44990#discussion_r209758253
X-GitHub-Login: Ma27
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

I'll look into this. I thought of reading `/run/user` first as easiest approach to get active sessions, but if there's an easier way to implement this in perl with `loginctl` I'll change this!

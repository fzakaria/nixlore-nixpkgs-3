From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Add restartTrigger for sshd_config
Date: Tue, 01 Jan 2019 20:08:47 +0000
Message-ID: <53050.rc244646533@nixpkgs.nixlore.dev>
In-Reply-To: <53050.patch.325e314aaeb1@nixpkgs.nixlore.dev>
References: <53050@nixpkgs.nixlore.dev> <53050.patch.325e314aaeb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53050#discussion_r244646533
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -387,6 +387,10 @@ in
>                  Restart = "always";
>                  Type = "simple";
>                });
> +
> +              restartTriggers = [

Are you sure this works? 
I believe `restartTriggers` should be an attribute of `service` (one level up), not of `serviceConfig`.

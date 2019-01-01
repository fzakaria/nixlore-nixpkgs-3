From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Add restartTrigger for sshd_config
Date: Tue, 01 Jan 2019 20:33:08 +0000
Message-ID: <53050.rc244646967@nixpkgs.nixlore.dev>
In-Reply-To: <53050.rc244646533@nixpkgs.nixlore.dev>
References: <53050@nixpkgs.nixlore.dev> <53050.rc244646533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53050#discussion_r244646967
X-GitHub-Login: ajs124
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

You're right, it should probably be and attribute of `service` instead of `serviceConfig`.

How about I close this and someone merges #48658.

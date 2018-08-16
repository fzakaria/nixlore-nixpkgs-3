From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslog-ng: fix reload service
Date: Thu, 16 Aug 2018 15:03:00 +0000
Message-ID: <45078.rc210631978@nixpkgs.nixlore.dev>
In-Reply-To: <45078.rc210511050@nixpkgs.nixlore.dev>
References: <45078@nixpkgs.nixlore.dev> <45078.rc210511050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45078#discussion_r210631978
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/syslog-ng.nix b/nixos/modules/services/logging/syslog-ng.nix
> @@ -85,10 +85,11 @@ in {
>        after = [ "multi-user.target" ]; # makes sure hostname etc is set
>        serviceConfig = {
>          Type = "notify";
> +        PIDFile = "${pidFile}";

systemd does some auto-detection for the main pid through forks, but I think since we have the pidfile already, we might as well pass it to be sure.

Is there a problem with `PIDFile = pidFile;`? I'm pretty sure the `"${..}` isn't needed, which is why I proposed this code in the first place.

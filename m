From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lidarr: Add dataDir option
Date: Tue, 22 Oct 2019 09:06:52 +0000
Message-ID: <71461.rc337403048@nixpkgs.nixlore.dev>
In-Reply-To: <71461.rc337236459@nixpkgs.nixlore.dev>
References: <71461@nixpkgs.nixlore.dev> <71461.rc337236459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71461#discussion_r337403048
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lidarr.nix b/nixos/modules/services/misc/lidarr.nix
> @@ -44,6 +50,10 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -"

Sounds good, just wanted to make sure. Thanks!

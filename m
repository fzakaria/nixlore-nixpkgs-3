From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] convos: init at 4.22
Date: Thu, 11 Jun 2020 11:32:15 +0000
Message-ID: <88940.rc438719453@nixpkgs.nixlore.dev>
In-Reply-To: <88940.rc438707751@nixpkgs.nixlore.dev>
References: <88940@nixpkgs.nixlore.dev> <88940.rc438707751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88940#discussion_r438719453
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/convos.nix b/nixos/modules/services/web-apps/convos.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.convos = {
> +      description = "Convos Service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      serviceConfig = {
> +        User = "convos";

Good point. I think it should work, and makes some of the other hardening options redundant. I'll need to test it a bit and update the commit.

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: init at 0.4
Date: Sat, 04 Feb 2017 14:13:18 +0000
Message-ID: <22175.rc99467364@nixpkgs.nixlore.dev>
In-Reply-To: <22175.patch.d91b39b3f966@nixpkgs.nixlore.dev>
References: <22175@nixpkgs.nixlore.dev> <22175.patch.d91b39b3f966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175#discussion_r99467364
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/illum.nix b/nixos/modules/services/hardware/illum.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.illum = {
> +      description = "illum";
> +      after = [ "basic.target" ];

`after = [ "basic.target" ]` is strictly unnecessary; it is the systemd default.

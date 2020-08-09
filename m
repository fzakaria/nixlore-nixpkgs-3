From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Sun, 09 Aug 2020 09:53:25 +0000
Message-ID: <48740.rc467562280@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc467167781@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc467167781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467562280
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +    };
> +
> +    config = mkIf cfg.enable {
> +      environment.systemPackages = [ mirakurun ];
> +      environment.etc = {
> +        "mirakurun/server.yml".source = settingsFmt.generate "server.yml" cfg.serverSettings;
> +        "mirakurun/tuners.yml" = mkIf (cfg.tunerSettings != null) {
> +          source = settingsFmt.generate "tuners.yml" cfg.tunerSettings;

I thought about this, and I think it's worth it because we'd get nice things like hardware detection and automatic channel scanning in exchange.

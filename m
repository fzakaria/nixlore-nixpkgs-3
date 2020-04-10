From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-command-configure: init at 4.2.0 with module
Date: Fri, 10 Apr 2020 19:26:37 +0000
Message-ID: <84926.rc406906882@nixpkgs.nixlore.dev>
In-Reply-To: <84926.patch.1a15216f6c65@nixpkgs.nixlore.dev>
References: <84926@nixpkgs.nixlore.dev> <84926.patch.1a15216f6c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84926#discussion_r406906882
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/dell-command-configure.nix b/nixos/modules/hardware/dell-command-configure.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +let
> +  cfg = config.hardware.dellCommandConfigure;
> +  
> +  configFile = pkgs.writeTextFile {
> +    name = "omreg.cfg";
> +    text = ''
> +hapi.omilcore.version=9.3.0

would be nicer with some more indentation

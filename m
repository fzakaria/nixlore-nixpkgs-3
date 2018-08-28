From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Tue, 28 Aug 2018 23:52:04 +0000
Message-ID: <45638.rc213507800@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213499436@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213499436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213507800
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,89 @@
> [...]
> +    environment.etc."incron.d/system" = {
> +      mode = "0444";
> +      text = "${cfg.systab}";
> +    };
> +    environment.etc."incron.allow" = mkIf (cfg.allow != null) {
> +      text = "${concatStringsSep "\n" cfg.allow}";
> +    };
> +    environment.etc."incron.deny" = mkIf (cfg.deny != null) {

Good idea. Implemented. Thank you.

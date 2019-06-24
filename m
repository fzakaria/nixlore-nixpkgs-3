From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Mon, 24 Jun 2019 21:08:11 +0000
Message-ID: <63634.rc296916289@nixpkgs.nixlore.dev>
In-Reply-To: <63634.rc296841739@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev> <63634.rc296841739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#discussion_r296916289
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -0,0 +1,265 @@
> [...]
> +        Specifies the initial password for the admin, i.e. the password assigned if the user does not already exist.
> +        The password specified here is world-readable in the Nix store, so it should be changed promptly.
> +      '';
> +    };
> +
> +    database = {
> +      type = mkOption {
> +        type = types.enum [ "mysql" ];

I'm planning to add another database backend shortly. You're correct... I should remove this option until that time.

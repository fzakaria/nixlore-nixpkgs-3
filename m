From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sun, 20 May 2018 14:43:20 +0000
Message-ID: <39482.rc189461326@nixpkgs.nixlore.dev>
In-Reply-To: <39482.rc189461222@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.rc189461222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r189461326
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -0,0 +1,123 @@
> [...]
> +      default = "/var/lib/meguca";
> +      description = "Location where meguca stores it's database and links.";
> +    };
> +
> +    password = mkOption {
> +      type = types.str;
> +      default = "meguca";
> +      description = "Password for the meguca database.";

If meguca also accepts unix sockets for database connections, authentication could be also done via user without any password.
I would not hardcode `meguca` as default password and rather let the user choose.

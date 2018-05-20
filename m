From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sun, 20 May 2018 17:41:20 +0000
Message-ID: <39482.rc189465542@nixpkgs.nixlore.dev>
In-Reply-To: <39482.rc189461222@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.rc189461222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r189465542
X-GitHub-Login: ghost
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

`meguca` is hard coded into upstream itself as the default, however with `postgresArgs` you can define the password to access the database with, in which is [set each service start](https://github.com/Chiiruno/nixpkgs/blob/614b7d5a13b4414caeb9628c2be23f776b6463cc/nixos/modules/services/web-servers/meguca.nix#L88-L91) with `password` field.

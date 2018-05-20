From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Sun, 20 May 2018 14:39:05 +0000
Message-ID: <39482.rc189461222@nixpkgs.nixlore.dev>
In-Reply-To: <39482.patch.e2f1a0575686@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.patch.e2f1a0575686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r189461222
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

The password is stored in clear text in nix readable for all users. We usually have at least an alternative option that stored the password in a file outside the nix store: https://github.com/NixOS/nixpkgs/issues/24288
Btw where is this password used in the service?

From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Tue, 23 Jun 2020 14:51:22 +0000
Message-ID: <83171.rc444286086@nixpkgs.nixlore.dev>
In-Reply-To: <83171.rc444233468@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev> <83171.rc444233468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#discussion_r444286086
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -600,6 +600,38 @@ in {
> [...]
> +          mcf = "^${sep}${scheme}${sep}${content}$";
> +        in
> +        if (user.hashedPassword != null
> +            && builtins.match mcf user.hashedPassword == null)
> +        then
> +        ''
> +          The password hash of user "${name}" may be invalid. You must set a
> +          valid hash or the user will be locked out of his account. Please

https://github.com/NixOS/nixpkgs/pull/91363

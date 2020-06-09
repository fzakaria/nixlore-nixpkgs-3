From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Tue, 09 Jun 2020 02:20:17 +0000
Message-ID: <83171.rc437100779@nixpkgs.nixlore.dev>
In-Reply-To: <83171.patch.470ce4784e82@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev> <83171.patch.470ce4784e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#discussion_r437100779
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -598,7 +598,35 @@ in {
> [...]
> +          scheme  = "${id}(${sep}${options})?";
> +          content = "${base64}${sep}${base64}";
> +          mcf = "^${sep}${scheme}${sep}${content}$";
> +        in
> +          user.hashedPassword != null
> +          -> builtins.match mcf user.hashedPassword != null;
> +        message = ''
> +          The password hash of user "${name}" is not valid. You must set a valid hash or

How do we distinguish between “not valid” and “we didn’t think about this implementation in our assertion check?”

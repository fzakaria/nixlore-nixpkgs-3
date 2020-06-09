From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Tue, 09 Jun 2020 14:18:43 +0000
Message-ID: <83171.rc437459432@nixpkgs.nixlore.dev>
In-Reply-To: <83171.rc437100779@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev> <83171.rc437100779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#discussion_r437459432
X-GitHub-Login: rnhmjoj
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

Currently we don't. Since this format is not specified in any standard I think that the only reasonable way is to match the hashes supported by glibc (which I believe is the only usable libc in NIxOS) and a few other common ones.

To avoid the rejecting valid hashes we could either make this only a warning or add a mechanism to let users override the check, maybe something with priorities.

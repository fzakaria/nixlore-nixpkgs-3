From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mutable user eval test
Date: Sun, 12 Nov 2017 20:36:27 +0000
Message-ID: <31034.rc150422510@nixpkgs.nixlore.dev>
In-Reply-To: <31034.patch.2d2c9860f954@nixpkgs.nixlore.dev>
References: <31034@nixpkgs.nixlore.dev> <31034.patch.2d2c9860f954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31034#discussion_r150422510
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -557,18 +557,77 @@ in {
> [...]
> +                  # Is root allowed explicitly denied from using a password?
> +                  if (ssh.permitRootLogin == "without-password"
> +                      || ssh.permitRootLogin == "prohibit-password")
> +                    then keyWorks
> +                  else
> +                  # Forced commands don't count as being allowed in
> +                  # and no means no
> +                  if (ssh.permitRootLogin == "forced-command"

Should be "forced-commands-only"

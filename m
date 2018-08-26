From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Sun, 26 Aug 2018 15:07:26 +0000
Message-ID: <45345.rc212829348@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#discussion_r212829348
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer-child.nix b/nixos/tests/installer-child.nix
> @@ -0,0 +1,246 @@
> [...]
> +          nesting.clone = [
> +          {
> +            boot.loader.grub.configurationName = "Work";
> +
> +            environment.etc = {
> +              "gitconfig".text = "
> +[core]
> +  gitproxy = none for work.com

In an [*indented string*](https://nixos.org/nix/manual/#idm140737318050944), the initial white spaces will be removed (keeping indentation in the final string).

This is a bit nitpicky, but makes for a more readable file.

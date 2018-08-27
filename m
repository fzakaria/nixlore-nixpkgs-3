From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Mon, 27 Aug 2018 08:44:45 +0000
Message-ID: <45345.rc212906243@nixpkgs.nixlore.dev>
In-Reply-To: <45345.rc212829348@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev> <45345.rc212829348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#discussion_r212906243
X-GitHub-Login: vmandela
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

I have fixed this now.  I had to use `''` instead of `"` when specifying the file contents.
